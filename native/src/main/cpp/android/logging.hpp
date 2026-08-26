#pragma once

#if defined(NDEBUG)

#define SI_LOGI(...) ((void) 0)
#define SI_LOGW(...) ((void) 0)
#define SI_LOGE(...) ((void) 0)

#else

#include <android/log.h>

#define SI_LOG_TAG "StorageRedirectInject"
#define SI_LOGI(...) __android_log_print(ANDROID_LOG_INFO, SI_LOG_TAG, __VA_ARGS__)
#define SI_LOGW(...) __android_log_print(ANDROID_LOG_WARN, SI_LOG_TAG, __VA_ARGS__)
#define SI_LOGE(...) __android_log_print(ANDROID_LOG_ERROR, SI_LOG_TAG, __VA_ARGS__)

#endif
