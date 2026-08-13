#pragma once

#include <span>
#include <string_view>

namespace storage_isolation::recovered {

// These are semantic fields, not recovered numeric bit positions.  The v29 ELF
// proves the six command-line spellings but does not expose the original enum.
struct FeatureOptions {
    bool isolation = false;
    bool file_monitor = false;
    bool fix_rename = false;
    bool media_provider_hook = false;
    bool media_provider_file_monitor = false;
    bool download_provider_hook = false;

    friend constexpr bool operator==(const FeatureOptions&,
                                     const FeatureOptions&) = default;
};

// Parses only the feature switches owned by the native injector. Unknown
// arguments are intentionally ignored because the same argument vector also
// carries version and process-launch metadata.
FeatureOptions parse_feature_options(std::span<const std::string_view> args);

// Returns true only for a switch consumed by parse_feature_options().
bool is_feature_option(std::string_view arg);

}  // namespace storage_isolation::recovered
