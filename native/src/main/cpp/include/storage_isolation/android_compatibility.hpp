#pragma once

#include <string_view>

namespace storage_isolation {

// Android 7 and newer keep java.io and libcore's Linux native methods in
// libopenjdk. The library moved into the ART APEX on current releases. Debug
// ART builds use libopenjdkd, so match the release/debug pair without depending
// on its partition. In POSIX basic regex syntax, d* also matches no suffix.
[[nodiscard]] constexpr std::string_view file_hook_library_pattern(
    int android_api_level) noexcept {
    return android_api_level >= 24
        ? ".*/libopenjdkd*\\.so$"
        : ".*\\.so$";
}

enum class MediaFuseMethodKind {
    unknown,
    insert_file_status,
    open_status,
    open_result,
};

// MediaProvider is a Mainline-updatable component, so identify its actual JNI
// contract instead of assuming that it always matches the device SDK level.
// Android 11 uses the three-argument status method. Some early/vendor builds
// expose its two-argument predecessor. Android 12 through Android 17 use the
// FileOpenResult contract below.
[[nodiscard]] constexpr MediaFuseMethodKind classify_media_fuse_method(
    std::string_view name, std::string_view signature) noexcept {
    if (name == "insertFileIfNecessaryForFuse" &&
        signature == "(Ljava/lang/String;I)I") {
        return MediaFuseMethodKind::insert_file_status;
    }
    if (name == "isOpenAllowedForFuse" &&
        (signature == "(Ljava/lang/String;I)I" ||
         signature == "(Ljava/lang/String;IZ)I")) {
        return MediaFuseMethodKind::open_status;
    }
    if (name == "onFileOpenForFuse" &&
        signature ==
            "(Ljava/lang/String;Ljava/lang/String;IIIZZZ)"
            "Lcom/android/providers/media/FileOpenResult;") {
        return MediaFuseMethodKind::open_result;
    }
    return MediaFuseMethodKind::unknown;
}

enum class MediaFuseOpenContract {
    unavailable,
    status,
    file_open_result,
};

[[nodiscard]] constexpr MediaFuseOpenContract media_fuse_open_contract(
    int android_api_level) noexcept {
    if (android_api_level == 30) return MediaFuseOpenContract::status;
    if (android_api_level >= 31) {
        return MediaFuseOpenContract::file_open_result;
    }
    return MediaFuseOpenContract::unavailable;
}

}  // namespace storage_isolation
