#include "storage_isolation/paths.hpp"

#include <charconv>
#include <limits>
#include <vector>

namespace storage_isolation::recovered {
namespace {

std::optional<std::uint32_t> parse_uint32(std::string_view value) {
    if (value.empty()) {
        return std::nullopt;
    }
    std::uint32_t result = 0;
    const auto [end, error] = std::from_chars(
        value.data(), value.data() + value.size(), result);
    if (error != std::errc{} || end != value.data() + value.size()) {
        return std::nullopt;
    }
    return result;
}

std::vector<std::string_view> split_absolute_path(std::string_view path) {
    std::vector<std::string_view> segments;
    if (path.empty() || path.front() != '/' ||
        (path.size() > 1 && path.back() == '/')) {
        return segments;
    }
    std::size_t begin = 1;
    while (begin < path.size()) {
        const auto end = path.find('/', begin);
        const auto segment = path.substr(
            begin, end == std::string_view::npos ? path.size() - begin
                                                 : end - begin);
        if (segment.empty() || segment == "." || segment == "..") {
            return {};
        }
        segments.push_back(segment);
        if (end == std::string_view::npos) {
            break;
        }
        begin = end + 1;
    }
    return segments;
}

bool valid_package_segment(std::string_view package_name) {
    return !package_name.empty() && package_name.find('/') == std::string_view::npos;
}

}  // namespace

std::string enabled_marker_path(std::uint32_t uid) {
    return std::string(kRuntimeStateDirectory) + "/" + std::to_string(uid);
}

std::optional<DaemonCandidate> parse_daemon_candidate(std::string_view name) {
    constexpr std::string_view prefix = "daemon-v";
    if (!name.starts_with(prefix)) {
        return std::nullopt;
    }
    const auto version_text = name.substr(prefix.size());
    int version = 0;
    const auto [end, error] = std::from_chars(
        version_text.data(), version_text.data() + version_text.size(), version);
    if (error != std::errc{} ||
        end != version_text.data() + version_text.size() || version <= 0) {
        return std::nullopt;
    }
    return DaemonCandidate{version, name};
}

std::optional<std::string> select_latest_daemon(
    std::span<const std::string_view> names, std::string_view directory) {
    std::optional<DaemonCandidate> best;
    for (const auto name : names) {
        const auto candidate = parse_daemon_candidate(name);
        if (candidate && (!best || candidate->version > best->version)) {
            best = candidate;
        }
    }
    if (!best) {
        return std::nullopt;
    }
    std::string result(directory);
    if (!result.empty() && result.back() != '/') {
        result.push_back('/');
    }
    result.append(best->file_name);
    return result;
}

std::optional<AppDataLocation> parse_app_data_path(std::string_view path) {
    const auto segments = split_absolute_path(path);

    // /data/data/<package>, /data/user/<package>, etc. The middle segment is
    // intentionally not named: the binary's %*[^/] wildcard does not constrain
    // it either.
    if (segments.size() == 3 && segments[0] == "data" &&
        valid_package_segment(segments[2])) {
        return AppDataLocation{0, std::string(segments[2]), std::nullopt};
    }

    // /data/user/<user>/<package> and /data/user_de/<user>/<package>.
    if (segments.size() == 4 && segments[0] == "data" &&
        valid_package_segment(segments[3])) {
        const auto user_id = parse_uint32(segments[2]);
        if (user_id) {
            return AppDataLocation{*user_id, std::string(segments[3]),
                                   std::nullopt};
        }
    }

    // /mnt/expand/<uuid>/user/<user>/<package>.
    if (segments.size() == 6 && segments[0] == "mnt" &&
        segments[1] == "expand" && valid_package_segment(segments[5])) {
        const auto user_id = parse_uint32(segments[4]);
        if (user_id) {
            return AppDataLocation{*user_id, std::string(segments[5]),
                                   std::string(segments[2])};
        }
    }

    return std::nullopt;
}

}  // namespace storage_isolation::recovered
