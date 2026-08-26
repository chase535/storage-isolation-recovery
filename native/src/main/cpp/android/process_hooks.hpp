#pragma once

#include <sys/types.h>

#include <jni.h>
#include <zygisk.hpp>

#include <string>

namespace storage_isolation::process_hooks {

struct FileHookOptions {
    bool monitor = false;
    bool fix_rename = false;
    bool isolation = false;
};

void install_file_hooks(zygisk::Api* api, const FileHookOptions& options,
                        std::string package_name, JavaVM* vm);
void install_media_provider_hooks(zygisk::Api* api, JNIEnv* env, JavaVM* vm,
                                  bool monitor_file_access);

}  // namespace storage_isolation::process_hooks
