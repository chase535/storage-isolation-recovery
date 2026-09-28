#include "storage_isolation/protocol.hpp"

#include <cstring>

namespace storage_isolation {

std::array<std::byte, kWireInt32Size> encode_wire_int32(
    std::int32_t value) {
    const auto bits = static_cast<std::uint32_t>(value);
    return {
        static_cast<std::byte>(bits & 0xffU),
        static_cast<std::byte>((bits >> 8U) & 0xffU),
        static_cast<std::byte>((bits >> 16U) & 0xffU),
        static_cast<std::byte>((bits >> 24U) & 0xffU),
    };
}

std::int32_t decode_wire_int32(
    std::span<const std::byte, kWireInt32Size> bytes) {
    const auto bits = std::to_integer<std::uint32_t>(bytes[0]) |
                      (std::to_integer<std::uint32_t>(bytes[1]) << 8U) |
                      (std::to_integer<std::uint32_t>(bytes[2]) << 16U) |
                      (std::to_integer<std::uint32_t>(bytes[3]) << 24U);
    std::int32_t value;
    std::memcpy(&value, &bits, sizeof(value));
    return value;
}

std::optional<CompanionCommand> decode_companion_command(
    std::span<const std::byte, kWireInt32Size> bytes) {
    switch (decode_wire_int32(bytes)) {
        case static_cast<std::int32_t>(CompanionCommand::finish):
            return CompanionCommand::finish;
        case static_cast<std::int32_t>(CompanionCommand::get_dex):
            return CompanionCommand::get_dex;
        case static_cast<std::int32_t>(
            CompanionCommand::check_enabled_for_uid):
            return CompanionCommand::check_enabled_for_uid;
        case static_cast<std::int32_t>(
            CompanionCommand::get_bridge_transaction):
            return CompanionCommand::get_bridge_transaction;
        default:
            return std::nullopt;
    }
}

std::array<std::byte, kWireInt32Size> encode_enabled_response(bool enabled) {
    return encode_wire_int32(enabled ? 1 : 0);
}

bool decode_enabled_response(
    std::span<const std::byte, kWireInt32Size> bytes) {
    return decode_wire_int32(bytes) != 0;
}

}  // namespace storage_isolation
