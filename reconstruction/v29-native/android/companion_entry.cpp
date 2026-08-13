// Android/Zygisk adapter for the host-tested protocol core.
//
// Confidence: command numbers, request/response int widths, marker path and the
// "descriptor then size" success response are all visible in the v29 ELF.
// Difference from the release: v29 caches the DEX in ashmem; this clean adapter
// sends a fresh read-only file descriptor. That is semantically sufficient for
// the client contract, but is not asserted to reproduce caching/error details.

#include "storage_isolation/fd_transport.hpp"
#include "storage_isolation/paths.hpp"
#include "storage_isolation/protocol.hpp"

#include <array>
#include <cerrno>
#include <cstddef>
#include <cstdint>
#include <fcntl.h>
#include <limits>
#include <sys/stat.h>
#include <unistd.h>

namespace storage_isolation::recovered::android_adapter {
namespace {

bool read_wire_int32(int fd, std::int32_t& result) {
    std::array<std::byte, kWireInt32Size> bytes{};
    if (!read_exact(fd, bytes)) {
        return false;
    }
    result = decode_wire_int32(bytes);
    return true;
}

bool write_wire_int32(int fd, std::int32_t value) {
    const auto bytes = encode_wire_int32(value);
    return write_exact(fd, bytes);
}

void serve_dex(int client_fd) {
    const int dex_fd = ::open(kModuleDexPath.data(), O_RDONLY | O_CLOEXEC);
    if (dex_fd < 0) {
        // The exact v29 no-DEX frame is not recoverable with confidence. Closing
        // the socket is unambiguous and makes the module client reject the load.
        return;
    }

    struct stat status {};
    if (::fstat(dex_fd, &status) != 0 || status.st_size <= 0 ||
        status.st_size > std::numeric_limits<DexSize>::max()) {
        ::close(dex_fd);
        return;
    }

    if (send_file_descriptor(client_fd, dex_fd)) {
        write_wire_int32(client_fd, static_cast<DexSize>(status.st_size));
    }
    ::close(dex_fd);
}

void serve_enabled_check(int client_fd) {
    std::int32_t uid = -1;
    if (!read_wire_int32(client_fd, uid) || uid < 0) {
        return;
    }
    const auto marker = enabled_marker_path(static_cast<std::uint32_t>(uid));
    write_wire_int32(client_fd, ::access(marker.c_str(), F_OK) == 0 ? 1 : 0);
}

}  // namespace

void handle_companion_client(int client_fd) {
    std::array<std::byte, kWireInt32Size> command_bytes{};
    if (!read_exact(client_fd, command_bytes)) {
        return;
    }
    const auto command = decode_companion_command(command_bytes);
    if (!command) {
        return;
    }
    switch (*command) {
        case CompanionCommand::get_dex:
            serve_dex(client_fd);
            return;
        case CompanionCommand::check_enabled_for_uid:
            serve_enabled_check(client_fd);
            return;
    }
}

}  // namespace storage_isolation::recovered::android_adapter

// The official API-v2 zygisk.hpp is intentionally not vendored here. Define
// STORAGE_ISOLATION_WITH_ZYGISK after supplying that header to expose the
// registration symbol expected by Magisk.
#if defined(STORAGE_ISOLATION_WITH_ZYGISK)
#include <zygisk.hpp>
REGISTER_ZYGISK_COMPANION(
    storage_isolation::recovered::android_adapter::handle_companion_client)
#endif
