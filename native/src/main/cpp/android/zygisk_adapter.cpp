// Conditional API-v2 ModuleBase glue. Supply the official zygisk.hpp and the
// integration functions below when building the Android adapter.

#if defined(STORAGE_ISOLATION_BUILD_ZYGISK_ADAPTER)

#include <jni.h>
#include <zygisk.hpp>

namespace storage_isolation::android_adapter {

void integration_on_load(zygisk::Api* api, JNIEnv* env);
void integration_pre_app(zygisk::Api* api, JNIEnv* env,
                         zygisk::AppSpecializeArgs* args);
void integration_post_app(zygisk::Api* api, JNIEnv* env,
                          const zygisk::AppSpecializeArgs* args);
void integration_pre_server(zygisk::Api* api, JNIEnv* env,
                            zygisk::ServerSpecializeArgs* args);
void integration_post_server(zygisk::Api* api, JNIEnv* env,
                             const zygisk::ServerSpecializeArgs* args);

class ZygiskAdapter final : public zygisk::ModuleBase {
public:
    void onLoad(zygisk::Api* api, JNIEnv* env) override {
        api_ = api;
        env_ = env;
        integration_on_load(api_, env_);
    }

    void preAppSpecialize(zygisk::AppSpecializeArgs* args) override {
        integration_pre_app(api_, env_, args);
    }

    void postAppSpecialize(
        const zygisk::AppSpecializeArgs* args) override {
        integration_post_app(api_, env_, args);
    }

    void preServerSpecialize(zygisk::ServerSpecializeArgs* args) override {
        integration_pre_server(api_, env_, args);
    }

    void postServerSpecialize(
        const zygisk::ServerSpecializeArgs* args) override {
        integration_post_server(api_, env_, args);
    }

private:
    zygisk::Api* api_ = nullptr;
    JNIEnv* env_ = nullptr;
};

}  // namespace storage_isolation::android_adapter

REGISTER_ZYGISK_MODULE(storage_isolation::android_adapter::ZygiskAdapter)

#endif  // STORAGE_ISOLATION_BUILD_ZYGISK_ADAPTER
