#pragma once

#include <array>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <span>

namespace storage_isolation {

// Values 1 and 2 are part of the Zygisk companion wire protocol.
enum class CompanionCommand : std::int32_t {
    finish = 0,
    get_dex = 1,
    check_enabled_for_uid = 2,
};

// Private Binder transactions exposed by the v29 application-side core
// service. Keep these values in the host-tested protocol layer: using the old
// v24 check-process transaction (10002) makes every recovered feature switch
// appear disabled even though the Zygisk module itself is loaded.
enum class CoreTransaction : std::int32_t {
    insert_file_monitor = 10001,
    check_process = 10005,
    insert_media_file_monitor = 10006,
};

inline constexpr std::int32_t kModuleVersionCode = 89;

inline constexpr std::size_t kWireInt32Size = 4;

// The release targets only little-endian Android ABIs and writes native int32
// values directly. Encoding the byte order explicitly makes the contract
// testable on any host.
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

}  // namespace storage_isolation
