#include "android_runtime.hpp"
#include "binder_hook.hpp"
#include "bridge_client.hpp"
#include "logging.hpp"
#include "process_hooks.hpp"

#include "storage_isolation/arguments.hpp"
#include "storage_isolation/fd_transport.hpp"
#include "storage_isolation/paths.hpp"
#include "storage_isolation/protocol.hpp"

#include <sys/types.h>

#include <zygisk.hpp>

#include <sys/system_properties.h>
#include <unistd.h>

#include <algorithm>
#include <array>
#include <cstdio>
#include <memory>
#include <span>
#include <string>
#include <string_view>
#include <vector>

namespace storage_isolation::android_adapter {
namespace {

static_assert(ZYGISK_API_VERSION == 5,
              "Storage Isolation requires the official Zygisk API v5 header");

// The external core daemon uses the recovered v29 transaction for root-only
// management actions. App-side action 2 uses the per-boot transaction instead.
constexpr jint kManagementBridgeTransaction = 0x5f5f5352;
constexpr const char* kSystemClass = "rikka/storageisolation/SystemProcess";
constexpr const char* kMediaClass =
    "rikka/storageisolation/MediaProviderProcess";
constexpr const char* kDownloadClass =
    "rikka/storageisolation/DownloadProviderProcess";

struct DexHandle {
    int descriptor = -1;
    DexSize size = 0;
};

bool receive_dex(int socket, DexHandle& result) {
    result.descriptor = receive_file_descriptor(socket);
    std::array<std::byte, kWireInt32Size> size{};
    const bool ok = result.descriptor >= 0 && read_exact(socket, size);
    if (!ok) {
        if (result.descriptor >= 0) ::close(result.descriptor);
        result.descriptor = -1;
        return false;
    }
    result.size = decode_wire_int32(size);
    if (result.size <= 0) {
        ::close(result.descriptor);
        result.descriptor = -1;
        return false;
    }
    return true;
}

bool receive_bridge_transaction(int socket, jint& result) {
    std::array<std::byte, kWireInt32Size> reply{};
    if (!read_exact(socket, reply)) return false;
    const auto transaction = decode_wire_int32(reply);
    if (!is_bridge_transaction(transaction)) return false;
    result = static_cast<jint>(transaction);
    return true;
}

void finish_companion_session(int socket) {
    const auto finish = encode_wire_int32(
        static_cast<std::int32_t>(CompanionCommand::finish));
    (void) write_exact(socket, finish);
}

bool request_dex(zygisk::Api* api, DexHandle& result,
                 jint& bridge_transaction) {
    const int socket = api ? api->connectCompanion() : -1;
    if (socket < 0) return false;
    const auto command = encode_wire_int32(
        static_cast<std::int32_t>(CompanionCommand::get_dex));
    const auto get_bridge = encode_wire_int32(static_cast<std::int32_t>(
        CompanionCommand::get_bridge_transaction));
    const bool dex_ok = write_exact(socket, command) &&
                        receive_dex(socket, result);
    const bool ok = dex_ok && write_exact(socket, get_bridge) &&
                    receive_bridge_transaction(socket, bridge_transaction);
    finish_companion_session(socket);
    ::close(socket);
    if (!ok && result.descriptor >= 0) {
        ::close(result.descriptor);
        result.descriptor = -1;
    }
    return ok;
}

bool request_app_state(zygisk::Api* api, std::uint32_t uid,
                       DexHandle& dex, bool& enabled,
                       jint& bridge_transaction) {
    enabled = false;
    const int socket = api ? api->connectCompanion() : -1;
    if (socket < 0) return false;
    const auto get_dex = encode_wire_int32(static_cast<std::int32_t>(
        CompanionCommand::get_dex));
    const auto check_uid = encode_wire_int32(static_cast<std::int32_t>(
        CompanionCommand::check_enabled_for_uid));
    const auto request = encode_wire_int32(static_cast<std::int32_t>(uid));
    const auto get_bridge = encode_wire_int32(static_cast<std::int32_t>(
        CompanionCommand::get_bridge_transaction));
    std::array<std::byte, kWireInt32Size> reply{};
    const bool dex_ok = write_exact(socket, get_dex) &&
                        receive_dex(socket, dex);
    const bool enabled_ok = dex_ok && write_exact(socket, check_uid) &&
                            write_exact(socket, request) &&
                            read_exact(socket, reply);
    if (enabled_ok) enabled = decode_enabled_response(reply);
    if (enabled_ok && write_exact(socket, get_bridge)) {
        (void) receive_bridge_transaction(socket, bridge_transaction);
    }
    finish_companion_session(socket);
    ::close(socket);
    return dex_ok;
}

std::string read_java_string(JNIEnv* env, jstring value) {
    if (!value) return {};
    const char* characters = env->GetStringUTFChars(value, nullptr);
    if (!characters) return {};
    std::string result(characters);
    env->ReleaseStringUTFChars(value, characters);
    return result;
}

std::vector<std::string> system_arguments(jint bridge_transaction) {
    return {"--version-code=89", "--version-name=v29.0.1",
            "--variant=zygisk:" + std::to_string(bridge_transaction)};
}

std::vector<std::string> provider_arguments() {
    return {"--version-code=89"};
}

void add_ext_data_rw_gid(JNIEnv* env, jintArray& gids) {
    constexpr jint kExtDataRw = 1078;

    const jsize count = gids == nullptr ? 0 : env->GetArrayLength(gids);
    if (env->ExceptionCheck()) {
        android_runtime::clear_pending_exception(env, "read supplemental GIDs");
        return;
    }
    std::vector<jint> values(static_cast<std::size_t>(count));
    if (count != 0) {
        env->GetIntArrayRegion(gids, 0, count, values.data());
        if (android_runtime::clear_pending_exception(
                env, "copy supplemental GIDs")) {
            return;
        }
        if (std::find(values.begin(), values.end(), kExtDataRw) !=
            values.end()) {
            return;
        }
    }
    values.push_back(kExtDataRw);
    jintArray replacement = env->NewIntArray(
        static_cast<jsize>(values.size()));
    if (replacement == nullptr || env->ExceptionCheck()) {
        android_runtime::clear_pending_exception(
            env, "allocate supplemental GIDs");
        return;
    }
    env->SetIntArrayRegion(replacement, 0,
                           static_cast<jsize>(values.size()), values.data());
    if (android_runtime::clear_pending_exception(
            env, "write supplemental GIDs")) {
        env->DeleteLocalRef(replacement);
        return;
    }
    gids = replacement;
}

jclass system_class = nullptr;
jmethodID system_exec_transact = nullptr;
jint system_bridge_transaction = 0;

bool handle_system_transaction(jboolean* result, JNIEnv* env, jobject,
                               va_list arguments) {
    va_list inspect;
    va_copy(inspect, arguments);
    const jint code = va_arg(inspect, jint);
    va_end(inspect);
    if ((code != kManagementBridgeTransaction &&
         code != system_bridge_transaction) ||
        !system_class ||
        !system_exec_transact) {
        return false;
    }
    *result = env->CallStaticBooleanMethodV(system_class,
                                             system_exec_transact, arguments);
    if (android_runtime::clear_pending_exception(
            env, "SystemProcess.execTransact")) {
        return false;
    }
    return true;
}

bool install_system_runtime(JNIEnv* env, android_runtime::DexRuntime& dex) {
    if (!dex.invoke(env, kSystemClass,
                    system_arguments(system_bridge_transaction))) {
        return false;
    }
    jclass local = dex.find_class(env, kSystemClass);
    if (!local) return false;
    system_exec_transact =
        env->GetStaticMethodID(local, "execTransact", "(IJJI)Z");
    system_class = static_cast<jclass>(env->NewGlobalRef(local));
    env->DeleteLocalRef(local);
    if (android_runtime::clear_pending_exception(
            env, "resolve SystemProcess.execTransact") ||
        !system_exec_transact || !system_class) {
        return false;
    }
    JavaVM* vm = nullptr;
    env->GetJavaVM(&vm);
    return binder_hook::install(vm, env, handle_system_transaction);
}

void repair_zte_process_name(JNIEnv* env) {
    if (__system_property_find("ro.vendor.product.ztename") == nullptr) return;
    jclass process = env->FindClass("android/os/Process");
    if (!process) return;
    jmethodID set_name = env->GetStaticMethodID(
        process, "setArgV0", "(Ljava/lang/String;)V");
    jstring name = env->NewStringUTF("system_server");
    if (set_name && name) env->CallStaticVoidMethod(process, set_name, name);
    android_runtime::clear_pending_exception(env, "restore system_server argv0");
    if (name) env->DeleteLocalRef(name);
    env->DeleteLocalRef(process);
}

}  // namespace

class StorageIsolationModule final : public zygisk::ModuleBase {
public:
    void onLoad(zygisk::Api* api, JNIEnv* env) override {
        api_ = api;
        env_ = env;
    }

    void preAppSpecialize(zygisk::AppSpecializeArgs* args) override {
        uid_ = args->uid;
        mount_external_ = args->mount_external;
        child_zygote_ = args->is_child_zygote && *args->is_child_zygote;
        process_name_ = read_java_string(env_, args->nice_name);
        const std::string app_data = read_java_string(env_, args->app_data_dir);
        const auto location = parse_app_data_path(app_data);
        package_name_ = location ? location->package_name : std::string{};

        DexHandle handle;
        bool enabled = false;
        if (uid_ >= 0 && request_app_state(
                api_, static_cast<std::uint32_t>(uid_), handle, enabled,
                bridge_transaction_)) {
            map_dex(handle);
        }
        if (enabled) {
            add_ext_data_rw_gid(env_, args->gids);
        }
    }

    void postAppSpecialize(const zygisk::AppSpecializeArgs*) override {
        if (child_zygote_ || mount_external_ == 0) {
            api_->setOption(zygisk::DLCLOSE_MODULE_LIBRARY);
            return;
        }
        if (bridge_transaction_ == 0) {
            dex_.reset();
            api_->setOption(zygisk::DLCLOSE_MODULE_LIBRARY);
            return;
        }

        bridge_client::set_bridge_transaction(bridge_transaction_);
        auto option_strings =
            bridge_client::request_process_options(env_, package_name_,
                                                   process_name_);
        std::vector<std::string_view> option_views;
        option_views.reserve(option_strings.size());
        for (const auto& option : option_strings) option_views.emplace_back(option);
        FeatureOptions features = parse_feature_options(option_views);

        if (!features.media_provider_hook &&
            !features.download_provider_hook) {
            dex_.reset();
        }

        JavaVM* vm = nullptr;
        env_->GetJavaVM(&vm);
        process_hooks::install_file_hooks(
            api_, {features.file_monitor, features.fix_rename,
                   features.isolation}, package_name_,
            vm);

        if (features.media_provider_hook) {
            if (features.media_provider_file_monitor) {
                process_hooks::install_media_provider_hooks(
                    api_, env_, vm, true);
            }
            if (dex_) dex_->invoke(env_, kMediaClass, provider_arguments());
        }
        if (dex_ && features.download_provider_hook) {
            dex_->invoke(env_, kDownloadClass, provider_arguments());
        }

        if (!features.file_monitor && !features.fix_rename &&
            !features.media_provider_hook &&
            !features.download_provider_hook) {
            api_->setOption(zygisk::DLCLOSE_MODULE_LIBRARY);
        }
    }

    void preServerSpecialize(zygisk::ServerSpecializeArgs*) override {
        prepare_dex();
        system_bridge_transaction = bridge_transaction_;
    }

    void postServerSpecialize(const zygisk::ServerSpecializeArgs*) override {
        repair_zte_process_name(env_);
        if (!dex_ || !install_system_runtime(env_, *dex_)) {
            SI_LOGE("failed to install system_server runtime");
        }
    }

private:
    void map_dex(DexHandle& handle) {
        auto runtime = std::make_unique<android_runtime::DexRuntime>();
        const bool mapped = runtime->map(handle.descriptor, handle.size);
        ::close(handle.descriptor);
        handle.descriptor = -1;
        if (mapped) dex_ = std::move(runtime);
    }

    void prepare_dex() {
        DexHandle handle;
        if (!request_dex(api_, handle, bridge_transaction_)) {
            SI_LOGE("failed to receive runtime DEX from companion");
            return;
        }
        map_dex(handle);
    }

    zygisk::Api* api_ = nullptr;
    JNIEnv* env_ = nullptr;
    jint uid_ = -1;
    jint mount_external_ = 0;
    bool child_zygote_ = false;
    jint bridge_transaction_ = 0;
    std::string process_name_;
    std::string package_name_;
    std::unique_ptr<android_runtime::DexRuntime> dex_;
};

}  // namespace storage_isolation::android_adapter

REGISTER_ZYGISK_MODULE(
    storage_isolation::android_adapter::StorageIsolationModule)
