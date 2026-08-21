#pragma once

#include <jni.h>

#include <string>
#include <vector>

namespace storage_isolation::bridge_client {

std::vector<std::string> request_process_options(JNIEnv* env,
                                                 const std::string& package);
void report_file_access(JNIEnv* env, const std::string& package,
                        const char* operation, const char* path, jint flags);

}  // namespace storage_isolation::bridge_client
