#pragma once

#include <array>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <span>

namespace storage_isolation::recovered {

// Values 1 and 2 are recovered from zygisk_companion_entry. The names are
// semantic: original C++ identifiers were stripped.
enum class CompanionCommand : std::int32_t {
    get_dex = 1,
    check_enabled_for_uid = 2,
};

inline constexpr std::size_t kWireInt32Size = 4;

// The release targets only little-endian Android ABIs and writes native int32
// values directly. Encoding the byte order explicitly makes the recovered
// contract testable on any host.
std::array<std::byte, kWireInt32Size> encode_wire_int32(std::int32_t value);
std::int32_t decode_wire_int32(
    std::span<const std::byte, kWireInt32Size> bytes);

std::optional<CompanionCommand> decode_companion_command(
    std::span<const std::byte, kWireInt32Size> bytes);

// Wire response following the descriptor transfer for command 1.
using DexSize = std::int32_t;

// Wire response for command 2. v29 writes a native int containing 0 or 1.
std::array<std::byte, kWireInt32Size> encode_enabled_response(bool enabled);
bool decode_enabled_response(
    std::span<const std::byte, kWireInt32Size> bytes);

}  // namespace storage_isolation::recovered
