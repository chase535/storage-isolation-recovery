#pragma once

#include <jni.h>

#include <cstdint>
#include <string>
#include <vector>

namespace storage_isolation::android_runtime {

class DexRuntime {
public:
    DexRuntime() = default;
    DexRuntime(const DexRuntime&) = delete;
    DexRuntime& operator=(const DexRuntime&) = delete;
    ~DexRuntime();

    bool map(int descriptor, std::int32_t size);
    bool initialize(JNIEnv* env);
    bool invoke(JNIEnv* env, const char* class_name,
                const std::vector<std::string>& arguments);
    jclass find_class(JNIEnv* env, const char* class_name);

private:
    void* address_ = nullptr;
    std::size_t size_ = 0;
    jobject loader_ = nullptr;
    jmethodID find_class_ = nullptr;
};

int android_api_level();
bool clear_pending_exception(JNIEnv* env, const char* operation);
void* find_loaded_symbol(const char* name);

}  // namespace storage_isolation::android_runtime
