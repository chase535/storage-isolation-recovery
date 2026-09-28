#pragma once

#include <array>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <span>

namespace storage_isolation {

// Values 1 through 3 are part of the Zygisk companion wire protocol.
enum class CompanionCommand : std::int32_t {
    finish = 0,
    get_dex = 1,
    check_enabled_for_uid = 2,
    get_bridge_transaction = 3,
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

// ActivityManager accepts private transaction codes outside its public AIDL
// range. Derive a fresh positive value at every boot so unprivileged apps
// cannot identify this bridge by probing one permanent magic number.
[[nodiscard]] constexpr std::int32_t bridge_transaction_from_random(
    std::uint32_t random) noexcept {
    return static_cast<std::int32_t>(0x60000000U |
                                     (random & 0x1fffffffU));
}

[[nodiscard]] constexpr bool is_bridge_transaction(
    std::int32_t value) noexcept {
    return (static_cast<std::uint32_t>(value) & 0xe0000000U) == 0x60000000U;
}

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
