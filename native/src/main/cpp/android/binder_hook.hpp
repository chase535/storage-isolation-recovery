#pragma once

#include <jni.h>

namespace storage_isolation::binder_hook {

using TransactionCallback =
    bool (*)(jboolean* result, JNIEnv* env, jobject binder, va_list arguments);

bool install(JavaVM* vm, JNIEnv* env, TransactionCallback callback);

}  // namespace storage_isolation::binder_hook
