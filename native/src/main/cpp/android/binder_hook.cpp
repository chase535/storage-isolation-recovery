#include "binder_hook.hpp"

#include "android_runtime.hpp"
#include "logging.hpp"

#include <dlfcn.h>

#include <cstring>

namespace storage_isolation::binder_hook {
namespace {

jmethodID original_exec_transact = nullptr;
JNIInvokeInterface* replacement_vm_table = nullptr;
JNINativeInterface* replacement_env_table = nullptr;
TransactionCallback transaction_callback = nullptr;

using CallBooleanMethodV =
    jboolean (*)(JNIEnv*, jobject, jmethodID, va_list);
using GetEnv = jint (*)(JavaVM*, void**, jint);
using AttachCurrentThread = jint (*)(JavaVM*, JNIEnv**, void*);
CallBooleanMethodV original_call_boolean = nullptr;
GetEnv original_get_env = nullptr;
AttachCurrentThread original_attach_current_thread = nullptr;
AttachCurrentThread original_attach_current_thread_as_daemon = nullptr;

jboolean call_boolean(JNIEnv* env, jobject object, jmethodID method,
                      va_list arguments) {
    if (method == original_exec_transact && transaction_callback != nullptr) {
        jboolean result = JNI_FALSE;
        // A JNI *MethodV call may advance its va_list. Keep the original list
        // intact so an exception in the bridge can safely fall through to the
        // real Binder.execTransact implementation on every ABI.
        va_list callback_arguments;
        va_copy(callback_arguments, arguments);
        const bool consumed = transaction_callback(
            &result, env, object, callback_arguments);
        va_end(callback_arguments);
        if (consumed) return result;
    }
    return original_call_boolean(env, object, method, arguments);
}

jint get_env(JavaVM* vm, void** env, jint version) {
    const jint result = original_get_env(vm, env, version);
    if (result == JNI_OK && env != nullptr && *env != nullptr) {
        static_cast<JNIEnv*>(*env)->functions = replacement_env_table;
    }
    return result;
}

jint attach_current_thread(JavaVM* vm, JNIEnv** env, void* arguments) {
    const jint result =
        original_attach_current_thread(vm, env, arguments);
    if (result == JNI_OK && env != nullptr && *env != nullptr) {
        (*env)->functions = replacement_env_table;
    }
    return result;
}

jint attach_current_thread_as_daemon(JavaVM* vm, JNIEnv** env,
                                     void* arguments) {
    const jint result =
        original_attach_current_thread_as_daemon(vm, env, arguments);
    if (result == JNI_OK && env != nullptr && *env != nullptr) {
        (*env)->functions = replacement_env_table;
    }
    return result;
}

using SetTableOverride = void (*)(const JNINativeInterface*);

bool install_art_override() {
    auto setter = reinterpret_cast<SetTableOverride>(::dlsym(
        RTLD_DEFAULT,
        "_ZN3art9JNIEnvExt16SetTableOverrideEPK18JNINativeInterface"));
    if (setter == nullptr) {
        setter = reinterpret_cast<SetTableOverride>(
            android_runtime::find_loaded_symbol(
                "_ZN3art9JNIEnvExt16SetTableOverrideEPK18JNINativeInterface"));
    }
    if (setter == nullptr) return false;
    setter(replacement_env_table);
    return true;
}

}  // namespace

bool install(JavaVM* vm, JNIEnv* env, TransactionCallback callback) {
    if (vm == nullptr || env == nullptr || callback == nullptr) return false;
    jclass binder = env->FindClass("android/os/Binder");
    if (binder == nullptr) return false;
    original_exec_transact =
        env->GetMethodID(binder, "execTransact", "(IJJI)Z");
    env->DeleteLocalRef(binder);
    if (android_runtime::clear_pending_exception(env, "resolve Binder.execTransact") ||
        original_exec_transact == nullptr) {
        return false;
    }

    transaction_callback = callback;
    original_call_boolean = env->functions->CallBooleanMethodV;
    replacement_env_table = new JNINativeInterface(*env->functions);
    replacement_env_table->CallBooleanMethodV = call_boolean;

    if (android_runtime::android_api_level() >= 26 && install_art_override()) {
        SI_LOGI("installed ART JNI override table");
        return true;
    }

    original_get_env = vm->functions->GetEnv;
    original_attach_current_thread = vm->functions->AttachCurrentThread;
    original_attach_current_thread_as_daemon =
        vm->functions->AttachCurrentThreadAsDaemon;
    replacement_vm_table = new JNIInvokeInterface(*vm->functions);
    replacement_vm_table->GetEnv = get_env;
    replacement_vm_table->AttachCurrentThread = attach_current_thread;
    replacement_vm_table->AttachCurrentThreadAsDaemon =
        attach_current_thread_as_daemon;
    vm->functions = replacement_vm_table;
    env->functions = replacement_env_table;
    SI_LOGW("ART override unavailable; installed direct JNI table hook");
    return true;
}

}  // namespace storage_isolation::binder_hook
