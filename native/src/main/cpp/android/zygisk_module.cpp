#include "android_runtime.hpp"
#include "binder_hook.hpp"
#include "bridge_client.hpp"
#include "logging.hpp"
#include "process_hooks.hpp"

#include "storage_isolation/arguments.hpp"
#include "storage_isolation/fd_transport.hpp"
#include "storage_isolation/paths.hpp"
#include "storage_isolation/protocol.hpp"

#include <zygisk.hpp>

#include <sys/system_properties.h>
#include <unistd.h>

#include <array>
#include <cstdio>
#include <memory>
#include <span>
#include <string>
#include <string_view>
#include <vector>

namespace storage_isolation::android_adapter {
namespace {

constexpr jint kBridgeTransaction = 0x5f5f5352;
constexpr const char* kSystemClass = "rikka/storageisolation/SystemProcess";
constexpr const char* kMediaClass =
    "rikka/storageisolation/MediaProviderProcess";
constexpr const char* kDownloadClass =
    "rikka/storageisolation/DownloadProviderProcess";

struct DexHandle {
    int descriptor = -1;
    DexSize size = 0;
};

bool request_dex(zygisk::Api* api, DexHandle& result) {
    const int socket = api ? api->connectCompanion() : -1;
    if (socket < 0) return false;
    const auto command = encode_wire_int32(
        static_cast<std::int32_t>(CompanionCommand::get_dex));
    if (!write_exact(socket, command)) {
        ::close(socket);
        return false;
    }
    result.descriptor = receive_file_descriptor(socket);
    std::array<std::byte, kWireInt32Size> size{};
    const bool ok = result.descriptor >= 0 && read_exact(socket, size);
    ::close(socket);
    if (!ok) {
        if (result.descriptor >= 0) ::close(result.descriptor);
        result.descriptor = -1;
        return false;
    }
    result.size = decode_wire_int32(size);
    return result.size > 0;
}

bool request_uid_enabled(zygisk::Api* api, std::uint32_t uid) {
    const int socket = api ? api->connectCompanion() : -1;
    if (socket < 0) return false;
    const auto command = encode_wire_int32(static_cast<std::int32_t>(
        CompanionCommand::check_enabled_for_uid));
    const auto request = encode_wire_int32(static_cast<std::int32_t>(uid));
    std::array<std::byte, kWireInt32Size> reply{};
    const bool enabled = write_exact(socket, command) &&
                         write_exact(socket, request) &&
                         read_exact(socket, reply) &&
                         decode_enabled_response(reply);
    ::close(socket);
    return enabled;
}

std::string read_java_string(JNIEnv* env, jstring value) {
    if (!value) return {};
    const char* characters = env->GetStringUTFChars(value, nullptr);
    if (!characters) return {};
    std::string result(characters);
    env->ReleaseStringUTFChars(value, characters);
    return result;
}

bool contains(std::string_view value, std::string_view needle) {
    return value.find(needle) != std::string_view::npos;
}

enum class ProcessKind { ordinary, media_provider, download_provider };

ProcessKind identify_process(std::string_view package,
                             std::string_view process) {
    if (contains(package, "providers.media") ||
        contains(process, "providers.media")) {
        return ProcessKind::media_provider;
    }
    if (contains(package, "providers.downloads") ||
        contains(process, "providers.downloads")) {
        return ProcessKind::download_provider;
    }
    return ProcessKind::ordinary;
}

std::vector<std::string> module_arguments() {
    return {"--variant=zygisk", "--version-name=v29.0.1",
            "--version-code=89"};
}

jclass system_class = nullptr;
jmethodID system_exec_transact = nullptr;

bool handle_system_transaction(jboolean* result, JNIEnv* env, jobject,
                               va_list arguments) {
    va_list inspect;
    va_copy(inspect, arguments);
    const jint code = va_arg(inspect, jint);
    va_end(inspect);
    if (code != kBridgeTransaction || !system_class ||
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
    if (!dex.invoke(env, kSystemClass, module_arguments())) return false;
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
        package_name_ = location ? location->package_name : process_name_;
        kind_ = identify_process(package_name_, process_name_);
        enabled_ = uid_ >= 0 &&
                   request_uid_enabled(api_, static_cast<std::uint32_t>(uid_));

        if (enabled_ || kind_ != ProcessKind::ordinary) {
            prepare_dex();
        } else {
            // postAppSpecialize has the matching ordinary-process early
            // return below. Keep these predicates paired: once dlclose is
            // requested no callback may be installed from this library.
            api_->setOption(zygisk::DLCLOSE_MODULE_LIBRARY);
        }
    }

    void postAppSpecialize(const zygisk::AppSpecializeArgs*) override {
        if ((!enabled_ && kind_ == ProcessKind::ordinary) || child_zygote_ ||
            mount_external_ == 0) {
            return;
        }

        auto option_strings =
            bridge_client::request_process_options(env_, package_name_,
                                                   process_name_);
        std::vector<std::string_view> option_views;
        option_views.reserve(option_strings.size());
        for (const auto& option : option_strings) option_views.emplace_back(option);
        FeatureOptions features = parse_feature_options(option_views);
        if (enabled_ && option_strings.empty()) features.isolation = true;

        JavaVM* vm = nullptr;
        env_->GetJavaVM(&vm);
        process_hooks::install_file_hooks(
            api_, {features.file_monitor, features.fix_rename}, package_name_,
            vm);

        if (!dex_) return;
        if (kind_ == ProcessKind::media_provider &&
            (features.media_provider_hook ||
             features.media_provider_file_monitor || enabled_)) {
            if (dex_->invoke(env_, kMediaClass, module_arguments())) {
                jclass type = dex_->find_class(env_, kMediaClass);
                if (type) {
                    process_hooks::install_media_provider_hooks(
                        api_, env_, type,
                        features.media_provider_file_monitor);
                    env_->DeleteLocalRef(type);
                }
            }
        } else if (kind_ == ProcessKind::download_provider &&
                   (features.download_provider_hook || enabled_)) {
            dex_->invoke(env_, kDownloadClass, module_arguments());
        }
    }

    void preServerSpecialize(zygisk::ServerSpecializeArgs*) override {
        prepare_dex();
    }

    void postServerSpecialize(const zygisk::ServerSpecializeArgs*) override {
        repair_zte_process_name(env_);
        if (!dex_ || !install_system_runtime(env_, *dex_)) {
            SI_LOGE("failed to install system_server runtime");
        }
    }

private:
    void prepare_dex() {
        DexHandle handle;
        if (!request_dex(api_, handle)) {
            SI_LOGE("failed to receive runtime DEX from companion");
            return;
        }
        auto runtime = std::make_unique<android_runtime::DexRuntime>();
        const bool mapped = runtime->map(handle.descriptor, handle.size);
        ::close(handle.descriptor);
        if (mapped) dex_ = std::move(runtime);
    }

    zygisk::Api* api_ = nullptr;
    JNIEnv* env_ = nullptr;
    jint uid_ = -1;
    jint mount_external_ = 0;
    bool child_zygote_ = false;
    bool enabled_ = false;
    ProcessKind kind_ = ProcessKind::ordinary;
    std::string process_name_;
    std::string package_name_;
    std::unique_ptr<android_runtime::DexRuntime> dex_;
};

}  // namespace storage_isolation::android_adapter

REGISTER_ZYGISK_MODULE(
    storage_isolation::android_adapter::StorageIsolationModule)
