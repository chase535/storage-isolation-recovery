#include "bridge_client.hpp"

#include "android_runtime.hpp"
#include "logging.hpp"

#include "storage_isolation/protocol.hpp"

#include <unistd.h>

#include <mutex>

namespace storage_isolation::bridge_client {
namespace {

constexpr jint kGetBinderAction = 2;
// The original v29 module gave the app-side core service up to roughly six
// seconds to become ready during early boot. Returning after only a few
// hundred milliseconds permanently disables hooks for that process lifetime.
constexpr int kBinderLookupAttempts = 60;
constexpr useconds_t kBinderRetryDelayUs = 100'000;

constexpr jint transaction_code(CoreTransaction transaction) {
    return static_cast<jint>(transaction);
}

struct Methods {
    std::mutex mutex;
    bool initialized = false;
    bool ready = false;
    jclass service_manager = nullptr;
    jclass parcel = nullptr;
    jclass binder = nullptr;
    jclass dead_object_exception = nullptr;
    jmethodID get_service = nullptr;
    jmethodID obtain = nullptr;
    jmethodID recycle = nullptr;
    jmethodID write_token = nullptr;
    jmethodID write_int = nullptr;
    jmethodID write_string = nullptr;
    jmethodID read_exception = nullptr;
    jmethodID read_binder = nullptr;
    jmethodID create_string_array = nullptr;
    jmethodID transact = nullptr;
    jobject service = nullptr;
    jint bridge_transaction = 0;
};

Methods methods;

jclass global_class(JNIEnv* env, const char* name) {
    jclass local = env->FindClass(name);
    if (local == nullptr) return nullptr;
    auto global = static_cast<jclass>(env->NewGlobalRef(local));
    env->DeleteLocalRef(local);
    return global;
}

bool initialize(JNIEnv* env) {
    std::lock_guard lock(methods.mutex);
    if (methods.initialized) return methods.ready;
    methods.initialized = true;

    methods.service_manager = global_class(env, "android/os/ServiceManager");
    methods.parcel = global_class(env, "android/os/Parcel");
    methods.binder = global_class(env, "android/os/IBinder");
    methods.dead_object_exception =
        global_class(env, "android/os/DeadObjectException");
    if (!methods.service_manager || !methods.parcel || !methods.binder ||
        !methods.dead_object_exception) {
        android_runtime::clear_pending_exception(env,
                                                 "resolve bridge classes");
        return false;
    }

    methods.get_service = env->GetStaticMethodID(
        methods.service_manager, "getService",
        "(Ljava/lang/String;)Landroid/os/IBinder;");
    methods.obtain = env->GetStaticMethodID(
        methods.parcel, "obtain", "()Landroid/os/Parcel;");
    methods.recycle = env->GetMethodID(methods.parcel, "recycle", "()V");
    methods.write_token = env->GetMethodID(
        methods.parcel, "writeInterfaceToken", "(Ljava/lang/String;)V");
    methods.write_int =
        env->GetMethodID(methods.parcel, "writeInt", "(I)V");
    methods.write_string = env->GetMethodID(
        methods.parcel, "writeString", "(Ljava/lang/String;)V");
    methods.read_exception =
        env->GetMethodID(methods.parcel, "readException", "()V");
    methods.read_binder = env->GetMethodID(
        methods.parcel, "readStrongBinder", "()Landroid/os/IBinder;");
    methods.create_string_array = env->GetMethodID(
        methods.parcel, "createStringArray", "()[Ljava/lang/String;");
    methods.transact = env->GetMethodID(
        methods.binder, "transact",
        "(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z");

    methods.ready = methods.get_service && methods.obtain && methods.recycle &&
                    methods.write_token && methods.write_int &&
                    methods.write_string && methods.read_exception &&
                    methods.read_binder && methods.create_string_array &&
                    methods.transact &&
                    !android_runtime::clear_pending_exception(
                        env, "resolve bridge methods");
    return methods.ready;
}

void recycle(JNIEnv* env, jobject parcel) {
    if (parcel == nullptr) return;
    env->CallVoidMethod(parcel, methods.recycle);
    if (env->ExceptionCheck()) env->ExceptionClear();
    env->DeleteLocalRef(parcel);
}

bool clear_transaction_exception(JNIEnv* env,
                                 [[maybe_unused]] const char* operation) {
    jthrowable exception = env->ExceptionOccurred();
    if (exception == nullptr) return false;
    env->ExceptionClear();
    const bool dead = methods.dead_object_exception &&
                      env->IsInstanceOf(exception,
                                        methods.dead_object_exception);
    SI_LOGE("%s failed with %s exception", operation,
            dead ? "DeadObject" : "Java");
    env->DeleteLocalRef(exception);
    return dead;
}

void invalidate_service(JNIEnv* env) {
    std::lock_guard lock(methods.mutex);
    if (methods.service != nullptr) {
        env->DeleteGlobalRef(methods.service);
        methods.service = nullptr;
    }
}

jobject cached_service(JNIEnv* env) {
    std::lock_guard lock(methods.mutex);
    return methods.service ? env->NewLocalRef(methods.service) : nullptr;
}

jobject obtain_service_once(JNIEnv* env) {
    if (jobject service = cached_service(env); service != nullptr) {
        return service;
    }

    jint bridge_transaction = 0;
    {
        std::lock_guard lock(methods.mutex);
        bridge_transaction = methods.bridge_transaction;
    }
    if (bridge_transaction == 0) return nullptr;

    jstring activity = env->NewStringUTF("activity");
    jobject activity_manager = activity
        ? env->CallStaticObjectMethod(methods.service_manager,
                                      methods.get_service, activity)
        : nullptr;
    if (activity) env->DeleteLocalRef(activity);
    if (clear_transaction_exception(env, "get activity service") ||
        !activity_manager) {
        return nullptr;
    }

    jobject data =
        env->CallStaticObjectMethod(methods.parcel, methods.obtain);
    jobject reply =
        env->CallStaticObjectMethod(methods.parcel, methods.obtain);
    jstring descriptor = env->NewStringUTF("android.app.IActivityManager");
    jobject received = nullptr;
    if (data && reply && descriptor) {
        env->CallVoidMethod(data, methods.write_token, descriptor);
        env->CallVoidMethod(data, methods.write_int, kGetBinderAction);
        const jboolean handled = env->CallBooleanMethod(
            activity_manager, methods.transact, bridge_transaction, data,
            reply, 0);
        if (handled && !env->ExceptionCheck()) {
            env->CallVoidMethod(reply, methods.read_exception);
            if (!env->ExceptionCheck()) {
                received =
                    env->CallObjectMethod(reply, methods.read_binder);
            }
        }
    }
    clear_transaction_exception(env, "obtain storage-isolation binder");
    if (received) {
        jobject global = env->NewGlobalRef(received);
        std::lock_guard lock(methods.mutex);
        if (!methods.service) {
            methods.service = global;
        } else if (global) {
            env->DeleteGlobalRef(global);
        }
    }
    if (descriptor) env->DeleteLocalRef(descriptor);
    recycle(env, reply);
    recycle(env, data);
    env->DeleteLocalRef(activity_manager);
    return received;
}

jobject obtain_service(JNIEnv* env, int attempts) {
    for (int attempt = 0; attempt < attempts; ++attempt) {
        if (jobject service = obtain_service_once(env); service != nullptr) {
            if (attempt != 0) {
                SI_LOGI("obtained bridge binder after %d retries", attempt);
            }
            return service;
        }
        if (attempt + 1 < attempts) ::usleep(kBinderRetryDelayUs);
    }
    return nullptr;
}

std::vector<std::string> request_process_options_once(
    JNIEnv* env, const std::string& package, const std::string& process,
    bool allow_retry) {
    std::vector<std::string> result;
    jobject service = obtain_service(env, kBinderLookupAttempts);
    if (!service) {
        SI_LOGW("core service unavailable for package=%s process=%s",
                package.c_str(), process.c_str());
        return result;
    }

    jobject data =
        env->CallStaticObjectMethod(methods.parcel, methods.obtain);
    jobject reply =
        env->CallStaticObjectMethod(methods.parcel, methods.obtain);
    jstring descriptor =
        env->NewStringUTF("moe.shizuku.redirectstorage.IService");
    jstring package_name = env->NewStringUTF(package.c_str());
    jstring process_name = env->NewStringUTF(process.c_str());
    jobjectArray values = nullptr;
    bool dead = false;
    if (data && reply && descriptor && package_name && process_name) {
        env->CallVoidMethod(data, methods.write_token, descriptor);
        env->CallVoidMethod(data, methods.write_int,
                            static_cast<jint>(kModuleVersionCode));
        env->CallVoidMethod(data, methods.write_string, package_name);
        env->CallVoidMethod(data, methods.write_string, process_name);
        const jboolean handled = env->CallBooleanMethod(
            service, methods.transact,
            transaction_code(CoreTransaction::check_process), data, reply, 0);
        if (handled && !env->ExceptionCheck()) {
            env->CallVoidMethod(reply, methods.read_exception);
            if (!env->ExceptionCheck()) {
                values = static_cast<jobjectArray>(
                    env->CallObjectMethod(reply,
                                          methods.create_string_array));
            }
        } else if (!env->ExceptionCheck()) {
            SI_LOGW("core service did not handle process-options transaction");
        }
        dead = clear_transaction_exception(env, "request process options");
    }

    if (values) {
        const jsize count = env->GetArrayLength(values);
        result.reserve(static_cast<std::size_t>(count));
        for (jsize index = 0; index < count; ++index) {
            auto value = static_cast<jstring>(
                env->GetObjectArrayElement(values, index));
            if (value) {
                const char* chars = env->GetStringUTFChars(value, nullptr);
                if (chars) result.emplace_back(chars);
                if (chars) env->ReleaseStringUTFChars(value, chars);
                env->DeleteLocalRef(value);
            }
        }
        env->DeleteLocalRef(values);
    }
    if (process_name) env->DeleteLocalRef(process_name);
    if (package_name) env->DeleteLocalRef(package_name);
    if (descriptor) env->DeleteLocalRef(descriptor);
    recycle(env, reply);
    recycle(env, data);
    env->DeleteLocalRef(service);

    if (dead && allow_retry) {
        invalidate_service(env);
        return request_process_options_once(env, package, process, false);
    }
    return result;
}

}  // namespace

void set_bridge_transaction(jint transaction) {
    std::lock_guard lock(methods.mutex);
    if (methods.bridge_transaction == transaction) return;
    methods.bridge_transaction = transaction;
    // This function runs before the first lookup in each specialized process,
    // so there cannot be a live cached reference from a previous boot token.
    methods.service = nullptr;
}

std::vector<std::string> request_process_options(
    JNIEnv* env, const std::string& package, const std::string& process) {
    if (!env || !initialize(env)) return {};
    return request_process_options_once(env, package, process, true);
}

void report_file_access(JNIEnv* env, const std::string& package,
                        const char* operation, const char* path, jint flags) {
    if (!env || !operation || !path || !initialize(env)) return;
    jobject service = obtain_service(env, 1);
    if (!service) return;
    jobject data =
        env->CallStaticObjectMethod(methods.parcel, methods.obtain);
    jstring descriptor = !env->ExceptionCheck()
        ? env->NewStringUTF("moe.shizuku.redirectstorage.IService")
        : nullptr;
    jstring package_name = !env->ExceptionCheck()
        ? env->NewStringUTF(package.c_str())
        : nullptr;
    jstring java_path = !env->ExceptionCheck()
        ? env->NewStringUTF(path)
        : nullptr;
    jstring java_operation = !env->ExceptionCheck()
        ? env->NewStringUTF(operation)
        : nullptr;
    bool dead = false;
    if (data && descriptor && package_name && java_path && java_operation) {
        env->CallVoidMethod(data, methods.write_token, descriptor);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_string, package_name);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_string, java_path);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_string, java_operation);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_int, flags);
        if (!env->ExceptionCheck()) {
            env->CallBooleanMethod(service, methods.transact,
                                   transaction_code(
                                       CoreTransaction::insert_file_monitor),
                                   data,
                                   nullptr, 1);
        }
    }
    // Clear before recycle(): invoking Parcel methods with a pending Java
    // exception can abort under CheckJNI. Monitoring must never change the
    // result of the intercepted file operation.
    dead = clear_transaction_exception(env, "report file access");
    if (java_operation) env->DeleteLocalRef(java_operation);
    if (java_path) env->DeleteLocalRef(java_path);
    if (package_name) env->DeleteLocalRef(package_name);
    if (descriptor) env->DeleteLocalRef(descriptor);
    recycle(env, data);
    env->DeleteLocalRef(service);
    if (dead) invalidate_service(env);
}

void report_media_file_access(JNIEnv* env, jint uid, const char* operation,
                              const char* path, jint flags) {
    if (!env || !operation || !path || !initialize(env)) return;
    jobject service = obtain_service(env, 1);
    if (!service) return;
    jobject data =
        env->CallStaticObjectMethod(methods.parcel, methods.obtain);
    jstring descriptor = !env->ExceptionCheck()
        ? env->NewStringUTF("moe.shizuku.redirectstorage.IService")
        : nullptr;
    jstring java_path = !env->ExceptionCheck()
        ? env->NewStringUTF(path)
        : nullptr;
    jstring java_operation = !env->ExceptionCheck()
        ? env->NewStringUTF(operation)
        : nullptr;
    bool dead = false;
    if (data && descriptor && java_path && java_operation) {
        env->CallVoidMethod(data, methods.write_token, descriptor);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_int, uid);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_string, java_path);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_string, java_operation);
        if (!env->ExceptionCheck())
            env->CallVoidMethod(data, methods.write_int, flags);
        if (!env->ExceptionCheck()) {
            env->CallBooleanMethod(
                service, methods.transact,
                transaction_code(CoreTransaction::insert_media_file_monitor),
                data, nullptr, 1);
        }
    }
    dead = clear_transaction_exception(env, "report media file access");
    if (java_operation) env->DeleteLocalRef(java_operation);
    if (java_path) env->DeleteLocalRef(java_path);
    if (descriptor) env->DeleteLocalRef(descriptor);
    recycle(env, data);
    env->DeleteLocalRef(service);
    if (dead) invalidate_service(env);
}

}  // namespace storage_isolation::bridge_client
