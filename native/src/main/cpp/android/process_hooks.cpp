#include "process_hooks.hpp"

#include "android_runtime.hpp"
#include "bridge_client.hpp"
#include "logging.hpp"

#include <dlfcn.h>
#include <fcntl.h>
#include <sys/sendfile.h>
#include <sys/stat.h>
#include <unistd.h>

#include <cerrno>
#include <cstdarg>
#include <cstring>
#include <optional>
#include <string>

namespace storage_isolation::process_hooks {
namespace {

JavaVM* java_vm = nullptr;
std::string package;
bool monitor_files = false;
bool monitor_media_files = false;
bool repair_cross_device_rename = false;

using Open = int (*)(const char*, int, ...);
using OpenAt = int (*)(int, const char*, int, ...);
using Creat = int (*)(const char*, mode_t);
using Mkdir = int (*)(const char*, mode_t);
using MkdirAt = int (*)(int, const char*, mode_t);
using Rename = int (*)(const char*, const char*);
using RenameAt = int (*)(int, const char*, int, const char*);

Open old_open = nullptr;
Open old_open64 = nullptr;
OpenAt old_openat = nullptr;
OpenAt old_openat64 = nullptr;
Creat old_creat = nullptr;
Creat old_creat64 = nullptr;
Mkdir old_mkdir = nullptr;
MkdirAt old_mkdirat = nullptr;
Rename old_rename = nullptr;
RenameAt old_renameat = nullptr;

bool needs_mode(int flags) {
    return (flags & O_CREAT) != 0
#ifdef O_TMPFILE
           || (flags & O_TMPFILE) == O_TMPFILE
#endif
        ;
}

struct PreserveErrno {
    int value = errno;
    ~PreserveErrno() { errno = value; }
};

void log_access(const char* operation, const char* path, int result,
                bool record_already_exists = false) {
    const PreserveErrno saved_errno;
    if (!monitor_files || path == nullptr ||
        std::strncmp(path, "/storage", 8) != 0) {
        return;
    }
    // v29 uses an event bitmask, not the raw O_* flags. The recovered common
    // values are success=1, failure=2 and an EEXIST bit at 0x20 for creation
    // operations. Other private bits are intentionally left unset.
    jint event_flags = result < 0 ? 2 : 1;
    if (result < 0 && record_already_exists && saved_errno.value == EEXIST) {
        event_flags |= 0x20;
    }
    // v29 sent this event to the Java-side core service. Keep logging useful
    // even when that service is temporarily unavailable.
    SI_LOGI("file access package=%s operation=%s path=%s", package.c_str(),
            operation, path);
    if (!java_vm) return;
    JNIEnv* env = nullptr;
    bool attached = false;
    const jint state = java_vm->GetEnv(reinterpret_cast<void**>(&env),
                                       JNI_VERSION_1_6);
    if (state == JNI_EDETACHED) {
        if (java_vm->AttachCurrentThread(&env, nullptr) != JNI_OK) return;
        attached = true;
    } else if (state != JNI_OK) {
        return;
    }
    bridge_client::report_file_access(env, package, operation, path,
                                      event_flags);
    if (attached) java_vm->DetachCurrentThread();
}

int hooked_open(const char* path, int flags, ...) {
    mode_t mode = 0;
    if (needs_mode(flags)) {
        va_list args;
        va_start(args, flags);
        mode = static_cast<mode_t>(va_arg(args, int));
        va_end(args);
    }
    if (!old_open) {
        errno = ENOSYS;
        return -1;
    }
    const int result = needs_mode(flags) ? old_open(path, flags, mode)
                                         : old_open(path, flags);
    log_access("open", path, result);
    return result;
}

int hooked_open64(const char* path, int flags, ...) {
    mode_t mode = 0;
    if (needs_mode(flags)) {
        va_list args;
        va_start(args, flags);
        mode = static_cast<mode_t>(va_arg(args, int));
        va_end(args);
    }
    if (!old_open64) {
        errno = ENOSYS;
        return -1;
    }
    int result = needs_mode(flags) ? old_open64(path, flags, mode)
                                    : old_open64(path, flags);
    if (result < 0 && errno == EEXIST && (flags & O_EXCL) != 0 && path &&
        std::strstr(path, ".oplusdownload") != nullptr) {
        result = old_open64(path, flags & ~O_EXCL, mode);
    }
    log_access("open64", path, result);
    return result;
}

int hooked_openat(int directory, const char* path, int flags, ...) {
    mode_t mode = 0;
    if (needs_mode(flags)) {
        va_list args;
        va_start(args, flags);
        mode = static_cast<mode_t>(va_arg(args, int));
        va_end(args);
    }
    if (!old_openat) {
        errno = ENOSYS;
        return -1;
    }
    const int result = needs_mode(flags)
        ? old_openat(directory, path, flags, mode)
        : old_openat(directory, path, flags);
    log_access("openat", path, result);
    return result;
}

int hooked_openat64(int directory, const char* path, int flags, ...) {
    mode_t mode = 0;
    if (needs_mode(flags)) {
        va_list args;
        va_start(args, flags);
        mode = static_cast<mode_t>(va_arg(args, int));
        va_end(args);
    }
    if (!old_openat64) {
        errno = ENOSYS;
        return -1;
    }
    const int result = needs_mode(flags)
        ? old_openat64(directory, path, flags, mode)
        : old_openat64(directory, path, flags);
    log_access("openat64", path, result);
    return result;
}

int hooked_creat(const char* path, mode_t mode) {
    if (!old_creat) { errno = ENOSYS; return -1; }
    const int result = old_creat(path, mode);
    log_access("creat", path, result, true);
    return result;
}
int hooked_creat64(const char* path, mode_t mode) {
    if (!old_creat64) { errno = ENOSYS; return -1; }
    const int result = old_creat64(path, mode);
    log_access("creat64", path, result, true);
    return result;
}
int hooked_mkdir(const char* path, mode_t mode) {
    if (!old_mkdir) { errno = ENOSYS; return -1; }
    const int result = old_mkdir(path, mode);
    log_access("mkdir", path, result, true);
    return result;
}
int hooked_mkdirat(int directory, const char* path, mode_t mode) {
    if (!old_mkdirat) { errno = ENOSYS; return -1; }
    const int result = old_mkdirat(directory, path, mode);
    log_access("mkdirat", path, result, true);
    return result;
}

bool copy_file(int old_directory, const char* old_path, int new_directory,
               const char* new_path) {
    const int input = ::openat(old_directory, old_path, O_RDONLY | O_CLOEXEC);
    if (input < 0) return false;
    struct stat status {};
    if (::fstat(input, &status) != 0) {
        ::close(input);
        return false;
    }
    const int output = ::openat(new_directory, new_path,
                                O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC,
                                status.st_mode & 0777);
    if (output < 0) {
        ::close(input);
        return false;
    }
    off_t offset = 0;
    off_t remaining = status.st_size;
    while (remaining != 0) {
        const ssize_t copied = ::sendfile(output, input, &offset,
                                          static_cast<size_t>(remaining));
        if (copied <= 0) break;
        remaining -= copied;
    }
    ::close(output);
    ::close(input);
    if (remaining != 0) {
        ::unlinkat(new_directory, new_path, 0);
        return false;
    }
    return true;
}

bool emulated_destination(const char* path) {
    return path && std::strncmp(path, "/storage/emulated/", 18) == 0;
}

int hooked_rename(const char* old_path, const char* new_path) {
    if (!old_rename) { errno = ENOSYS; return -1; }
    int result = old_rename(old_path, new_path);
    if (result < 0 && errno == EXDEV && repair_cross_device_rename &&
        emulated_destination(new_path) &&
        copy_file(AT_FDCWD, old_path, AT_FDCWD, new_path)) {
        result = ::unlink(old_path);
        if (result == 0) errno = 0;
    }
    log_access("rename", new_path, result);
    return result;
}

int hooked_renameat(int old_directory, const char* old_path,
                    int new_directory, const char* new_path) {
    if (!old_renameat) { errno = ENOSYS; return -1; }
    int result = old_renameat(old_directory, old_path, new_directory, new_path);
    if (result < 0 && errno == EXDEV && repair_cross_device_rename &&
        emulated_destination(new_path) &&
        copy_file(old_directory, old_path, new_directory, new_path)) {
        result = ::unlinkat(old_directory, old_path, 0);
        if (result == 0) errno = 0;
    }
    log_access("renameat", new_path, result);
    return result;
}

jclass media_runtime_class = nullptr;
jmethodID fuse_insert_bridge = nullptr;
jmethodID fuse_open_legacy_bridge = nullptr;
jmethodID fuse_open_bridge = nullptr;
jmethodID platform_fuse_insert = nullptr;
jmethodID platform_fuse_open_legacy = nullptr;
jmethodID platform_fuse_open = nullptr;

using GetMethodId = jmethodID (*)(JNIEnv*, jclass, const char*, const char*);
using RegisterNatives = jint (*)(JNIEnv*, jclass, const JNINativeMethod*, jint);
using CallIntMethodV = jint (*)(JNIEnv*, jobject, jmethodID, va_list);
using CallObjectMethodV = jobject (*)(JNIEnv*, jobject, jmethodID, va_list);
using NativeNew = jlong (*)(JNIEnv*, jobject, jobject);
using SetTableOverride = void (*)(const JNINativeInterface*);

GetMethodId original_get_method_id = nullptr;
RegisterNatives original_register_natives = nullptr;
CallIntMethodV original_call_int_method = nullptr;
CallObjectMethodV original_call_object_method = nullptr;
NativeNew original_native_new = nullptr;
JNINativeInterface* media_jni_table = nullptr;

struct FuseResultMetadata {
    jint status;
    jint uid;
    jint transforms_uid;
};

jint event_flags_for_status(jint status) {
    if (status == EEXIST) return 0x22;
    return status == 0 ? 1 : 2;
}

std::optional<FuseResultMetadata> read_fuse_result_metadata(
    JNIEnv* env, jobject result) {
    if (env == nullptr || result == nullptr) return std::nullopt;
    jclass type = env->GetObjectClass(result);
    if (type == nullptr || env->ExceptionCheck()) {
        if (env->ExceptionCheck()) env->ExceptionClear();
        if (type != nullptr) env->DeleteLocalRef(type);
        return std::nullopt;
    }
    const jfieldID status = env->GetFieldID(type, "status", "I");
    if (status == nullptr || env->ExceptionCheck()) {
        if (env->ExceptionCheck()) env->ExceptionClear();
        env->DeleteLocalRef(type);
        return std::nullopt;
    }
    const jfieldID uid = env->GetFieldID(type, "uid", "I");
    if (uid == nullptr || env->ExceptionCheck()) {
        if (env->ExceptionCheck()) env->ExceptionClear();
        env->DeleteLocalRef(type);
        return std::nullopt;
    }
    const jfieldID transforms_uid =
        env->GetFieldID(type, "transformsUid", "I");
    if (transforms_uid == nullptr || env->ExceptionCheck()) {
        if (env->ExceptionCheck()) env->ExceptionClear();
        env->DeleteLocalRef(type);
        return std::nullopt;
    }
    FuseResultMetadata metadata{
        env->GetIntField(result, status),
        env->GetIntField(result, uid),
        env->GetIntField(result, transforms_uid),
    };
    const bool failed = env->ExceptionCheck();
    if (failed) env->ExceptionClear();
    env->DeleteLocalRef(type);
    if (failed) return std::nullopt;
    return metadata;
}

jmethodID hooked_get_method_id(JNIEnv* env, jclass type, const char* name,
                               const char* signature) {
    jmethodID result = original_get_method_id(env, type, name, signature);
    if (name == nullptr || signature == nullptr) return result;
    if (std::strcmp(name, "insertFileIfNecessaryForFuse") == 0 &&
        std::strcmp(signature, "(Ljava/lang/String;I)I") == 0) {
        platform_fuse_insert = result;
    } else if (std::strcmp(name, "isOpenAllowedForFuse") == 0 &&
               std::strcmp(signature, "(Ljava/lang/String;I)I") == 0) {
        platform_fuse_open_legacy = result;
    } else if (std::strcmp(name, "onFileOpenForFuse") == 0 &&
               std::strcmp(
                   signature,
                   "(Ljava/lang/String;Ljava/lang/String;IIIZZZ)"
                   "Lcom/android/providers/media/FileOpenResult;") == 0) {
        platform_fuse_open = result;
    }
    return result;
}

jint hooked_call_int_method(JNIEnv* env, jobject object, jmethodID method,
                            va_list arguments) {
    va_list platform_arguments;
    va_copy(platform_arguments, arguments);
    const jint platform = original_call_int_method(env, object, method,
                                                    platform_arguments);
    va_end(platform_arguments);
    if (method != platform_fuse_insert && method != platform_fuse_open_legacy) {
        return platform;
    }
    if (env->ExceptionCheck()) return platform;
    va_list inspect;
    va_copy(inspect, arguments);
    auto path = va_arg(inspect, jstring);
    const jint uid = va_arg(inspect, jint);
    va_end(inspect);
    if (!media_runtime_class) return platform;
    const jmethodID bridge = method == platform_fuse_open_legacy
        ? fuse_open_legacy_bridge
        : fuse_insert_bridge;
    if (!bridge) return platform;
    const jint result = method == platform_fuse_open_legacy
        ? env->CallStaticIntMethod(media_runtime_class, bridge, path, uid,
                                   platform)
        : env->CallStaticIntMethod(media_runtime_class, bridge, path, uid,
                                   platform);
    if (android_runtime::clear_pending_exception(env,
                                                 "FUSE integer bridge")) {
        return platform;
    }
    if (monitor_media_files && path) {
        const char* chars = env->GetStringUTFChars(path, nullptr);
        if (chars) {
            const std::string reported_path(chars);
            env->ReleaseStringUTFChars(path, chars);
            bridge_client::report_media_file_access(
                env, uid,
                method == platform_fuse_open_legacy ? "open" : "creat",
                reported_path.c_str(),
                event_flags_for_status(result));
        }
        android_runtime::clear_pending_exception(env,
                                                 "FUSE monitor report");
    }
    return result;
}

jobject hooked_call_object_method(JNIEnv* env, jobject object,
                                  jmethodID method, va_list arguments) {
    va_list platform_arguments;
    va_copy(platform_arguments, arguments);
    jobject platform = original_call_object_method(
        env, object, method, platform_arguments);
    va_end(platform_arguments);
    if (method != platform_fuse_open || platform == nullptr ||
        !media_runtime_class ||
        !fuse_open_bridge) {
        return platform;
    }
    if (env->ExceptionCheck()) return platform;
    va_list inspect;
    va_copy(inspect, arguments);
    auto path = va_arg(inspect, jstring);
    auto io_path = va_arg(inspect, jstring);
    const jint uid = va_arg(inspect, jint);
    const jint tid = va_arg(inspect, jint);
    const jint reason = va_arg(inspect, jint);
    const auto write = static_cast<jboolean>(va_arg(inspect, int));
    const auto redact = static_cast<jboolean>(va_arg(inspect, int));
    const auto log_metrics = static_cast<jboolean>(va_arg(inspect, int));
    va_end(inspect);
    jobject result = env->CallStaticObjectMethod(
        media_runtime_class, fuse_open_bridge, path, io_path, uid, tid, reason,
        write, redact, log_metrics, platform);
    if (android_runtime::clear_pending_exception(env, "FUSE open bridge")) {
        return platform;
    }
    if (result == nullptr) return platform;
    if (monitor_media_files && path) {
        const auto metadata = read_fuse_result_metadata(env, result);
        if (metadata) {
            const char* chars = env->GetStringUTFChars(path, nullptr);
            if (chars) {
                const std::string reported_path(chars);
                env->ReleaseStringUTFChars(path, chars);
                bridge_client::report_media_file_access(
                    env, metadata->uid, "open", reported_path.c_str(),
                    event_flags_for_status(metadata->status));
            }
            android_runtime::clear_pending_exception(
                env, "FUSE monitor report");
        }
    }
    if (platform && result != platform) env->DeleteLocalRef(platform);
    return result;
}

jlong hooked_native_new(JNIEnv* env, jobject object, jobject provider) {
    env->functions = media_jni_table;
    return original_native_new ? original_native_new(env, object, provider) : 0;
}

jint hooked_register_natives(JNIEnv* env, jclass type,
                             const JNINativeMethod* methods, jint count) {
    if (methods == nullptr || count <= 0) {
        return original_register_natives(env, type, methods, count);
    }
    auto* replacements = new JNINativeMethod[static_cast<size_t>(count)];
    std::memcpy(replacements, methods,
                sizeof(JNINativeMethod) * static_cast<size_t>(count));
    for (jint index = 0; index < count; ++index) {
        if (replacements[index].name != nullptr &&
            replacements[index].signature != nullptr &&
            std::strcmp(replacements[index].name, "native_new") == 0 &&
            std::strcmp(replacements[index].signature,
                        "(Lcom/android/providers/media/MediaProvider;)J") == 0) {
            original_native_new =
                reinterpret_cast<NativeNew>(replacements[index].fnPtr);
            replacements[index].fnPtr =
                reinterpret_cast<void*>(hooked_native_new);
        }
    }
    const jint result = original_register_natives(env, type, replacements,
                                                   count);
    delete[] replacements;
    return result;
}

bool install_media_jni_table(JNIEnv* env) {
    media_jni_table = new JNINativeInterface(*env->functions);
    original_get_method_id = env->functions->GetMethodID;
    original_register_natives = env->functions->RegisterNatives;
    original_call_int_method = env->functions->CallIntMethodV;
    original_call_object_method = env->functions->CallObjectMethodV;
    media_jni_table->GetMethodID = hooked_get_method_id;
    media_jni_table->RegisterNatives = hooked_register_natives;
    media_jni_table->CallIntMethodV = hooked_call_int_method;
    media_jni_table->CallObjectMethodV = hooked_call_object_method;

    auto setter = reinterpret_cast<SetTableOverride>(
        android_runtime::find_loaded_symbol(
            "_ZN3art9JNIEnvExt16SetTableOverrideEPK18JNINativeInterface"));
    if (setter) {
        setter(media_jni_table);
        return true;
    }
    env->functions = media_jni_table;
    return true;
}

}  // namespace

void install_file_hooks(zygisk::Api* api, const FileHookOptions& options,
                        std::string package_name, JavaVM* vm) {
    if (api == nullptr) return;
    java_vm = vm;
    package = std::move(package_name);
    monitor_files = options.monitor;
    repair_cross_device_rename = options.fix_rename;
    if (!options.monitor && !options.fix_rename) return;
    // Android 7+ routes java.io/libcore operations through libopenjdk. Android
    // 6 needs the original broad fallback because that PLT boundary does not
    // exist there.
    const char* libraries = android_runtime::android_api_level() >= 24
        ? ".*/libopenjdk\\.so$"
        : ".*\\.so$";
#define SI_HOOK(symbol, function, original) \
    api->pltHookRegister(libraries, symbol, reinterpret_cast<void*>(function), \
                         reinterpret_cast<void**>(&(original)))
    SI_HOOK("open", hooked_open, old_open);
    SI_HOOK("open64", hooked_open64, old_open64);
    SI_HOOK("openat", hooked_openat, old_openat);
    SI_HOOK("openat64", hooked_openat64, old_openat64);
    SI_HOOK("creat", hooked_creat, old_creat);
    SI_HOOK("creat64", hooked_creat64, old_creat64);
    SI_HOOK("mkdir", hooked_mkdir, old_mkdir);
    SI_HOOK("mkdirat", hooked_mkdirat, old_mkdirat);
    SI_HOOK("rename", hooked_rename, old_rename);
    SI_HOOK("renameat", hooked_renameat, old_renameat);
#undef SI_HOOK
    api->pltHookExclude(".*/linker$", nullptr);
    api->pltHookExclude(".*/linker64$", nullptr);
    api->pltHookExclude(".*/libwebviewchromium.so$", nullptr);
    if (!api->pltHookCommit()) SI_LOGE("failed to commit libc hooks");
}

void install_media_provider_hooks(zygisk::Api* api, JNIEnv* env,
                                  jclass runtime_class,
                                  bool monitor_file_access) {
    if (api == nullptr || env == nullptr || runtime_class == nullptr) return;
    monitor_media_files = monitor_file_access;
    media_runtime_class =
        static_cast<jclass>(env->NewGlobalRef(runtime_class));
    if (media_runtime_class != nullptr) {
        fuse_insert_bridge = env->GetStaticMethodID(
            media_runtime_class, "onFuseInsert", "(Ljava/lang/String;II)I");
    }
    if (!env->ExceptionCheck() && media_runtime_class != nullptr) {
        fuse_open_legacy_bridge = env->GetStaticMethodID(
            media_runtime_class, "onFuseOpenLegacy",
            "(Ljava/lang/String;II)I");
    }
    if (!env->ExceptionCheck() && media_runtime_class != nullptr) {
        fuse_open_bridge = env->GetStaticMethodID(
            media_runtime_class, "onFuseOpen",
            "(Ljava/lang/String;Ljava/lang/String;IIIZZZLjava/lang/Object;)"
            "Ljava/lang/Object;");
    }
    if (android_runtime::clear_pending_exception(env,
                                                 "resolve FUSE Java bridge")) {
        if (media_runtime_class != nullptr) {
            env->DeleteGlobalRef(media_runtime_class);
            media_runtime_class = nullptr;
        }
        return;
    }
    (void) api;
    if (!install_media_jni_table(env)) {
        SI_LOGE("failed to install MediaProvider JNI table hook");
    }
}

}  // namespace storage_isolation::process_hooks
