#pragma once

#include <jni.h>

#include <string>
#include <vector>

namespace storage_isolation::bridge_client {

void set_bridge_transaction(jint transaction);
std::vector<std::string> request_process_options(JNIEnv* env,
                                                 const std::string& package,
                                                 const std::string& process);
void report_file_access(JNIEnv* env, const std::string& package,
                        const char* operation, const char* path, jint flags);
void report_media_file_access(JNIEnv* env, jint uid, const char* operation,
                              const char* path, jint flags);

}  // namespace storage_isolation::bridge_client
