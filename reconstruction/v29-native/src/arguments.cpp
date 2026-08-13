#include "storage_isolation/arguments.hpp"

namespace storage_isolation::recovered {
namespace {

constexpr std::string_view kEnableIsolation = "--enable-isolation";
constexpr std::string_view kEnableFileMonitor = "--enable-file-monitor";
constexpr std::string_view kEnableFixRename = "--enable-fix-rename";
constexpr std::string_view kEnableMediaProviderHook =
    "--enable-media-provider-hook";
constexpr std::string_view kEnableMediaProviderFileMonitor =
    "--enable-media-provider-file-monitor";
constexpr std::string_view kEnableDownloadProviderHook =
    "--enable-download-provider-hook";

}  // namespace

bool is_feature_option(std::string_view arg) {
    return arg == kEnableIsolation || arg == kEnableFileMonitor ||
           arg == kEnableFixRename || arg == kEnableMediaProviderHook ||
           arg == kEnableMediaProviderFileMonitor ||
           arg == kEnableDownloadProviderHook;
}

FeatureOptions parse_feature_options(
    std::span<const std::string_view> args) {
    FeatureOptions result;
    for (const auto arg : args) {
        if (arg == kEnableIsolation) {
            result.isolation = true;
        } else if (arg == kEnableFileMonitor) {
            result.file_monitor = true;
        } else if (arg == kEnableFixRename) {
            result.fix_rename = true;
        } else if (arg == kEnableMediaProviderHook) {
            result.media_provider_hook = true;
        } else if (arg == kEnableMediaProviderFileMonitor) {
            result.media_provider_file_monitor = true;
        } else if (arg == kEnableDownloadProviderHook) {
            result.download_provider_hook = true;
        }
    }
    return result;
}

}  // namespace storage_isolation::recovered
