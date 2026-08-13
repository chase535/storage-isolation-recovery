#pragma once

#include <cstdint>
#include <optional>
#include <span>
#include <string>
#include <string_view>

namespace storage_isolation::recovered {

inline constexpr std::string_view kStateRoot =
    "/data/adb/storage-isolation";
inline constexpr std::string_view kRuntimeStateDirectory =
    "/data/adb/storage-isolation/.tmp";
inline constexpr std::string_view kDaemonDirectory =
    "/data/adb/storage-isolation/bin";
inline constexpr std::string_view kModuleDexPath =
    "/data/adb/modules/zygisk-storage-isolation/main.dex";
inline constexpr std::string_view kInstalledDexPath =
    "/data/system/storage-isolation/main.dex";
inline constexpr std::string_view kInstalledOatDirectory =
    "/data/system/storage-isolation/oat";

std::string enabled_marker_path(std::uint32_t uid);

struct DaemonCandidate {
    int version;
    std::string_view file_name;
};

// Exact grammar recovered from the starter: daemon-v%d. This clean rewrite is
// deliberately stricter than sscanf: trailing characters and non-positive
// versions are rejected.
std::optional<DaemonCandidate> parse_daemon_candidate(std::string_view name);

// Returns the complete path for the highest valid version. Ties keep the first
// candidate, matching a single directory scan without inventing a tie-breaker.
std::optional<std::string> select_latest_daemon(
    std::span<const std::string_view> names,
    std::string_view directory = kDaemonDirectory);

struct AppDataLocation {
    std::uint32_t user_id;
    std::string package_name;
    std::optional<std::string> volume_uuid;

    friend bool operator==(const AppDataLocation&,
                           const AppDataLocation&) = default;
};

// Semantic reconstruction of the three sscanf patterns present in v29:
//   /data/<segment>/<package>
//   /data/<segment>/<user>/<package>
//   /mnt/expand/<uuid>/<segment>/<user>/<package>
// The legacy first form is assigned Android user 0. This function accepts only
// exact, normalized paths; it does not canonicalize or access the filesystem.
std::optional<AppDataLocation> parse_app_data_path(std::string_view path);

}  // namespace storage_isolation::recovered
