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

#include "logging.hpp"

#include <array>
#include <cerrno>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <dlfcn.h>
#include <fcntl.h>
#include <limits>
#include <mutex>
#include <sys/mman.h>
#include <sys/types.h>
#include <unistd.h>

namespace storage_isolation::android_adapter {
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

using AshmemCreateRegion = int (*)(const char*, size_t);
using AshmemSetProtRegion = int (*)(int, int);

std::mutex dex_cache_mutex;
int dex_cache_fd = -1;
DexSize dex_cache_size = 0;

bool create_dex_cache() {
    const int source_fd = ::open(kModuleDexPath.data(), O_RDONLY | O_CLOEXEC);
    if (source_fd < 0) {
        SI_LOGE("open %s failed with %d: %s", kModuleDexPath.data(), errno,
                std::strerror(errno));
        return false;
    }
    const off_t source_size = ::lseek(source_fd, 0, SEEK_END);
    if (source_size <= 0 ||
        source_size > std::numeric_limits<DexSize>::max()) {
        SI_LOGE("lseek %s failed with %d: %s", kModuleDexPath.data(), errno,
                std::strerror(errno));
        ::close(source_fd);
        return false;
    }

    constexpr const char* libcutils_path =
#if defined(__LP64__)
        "/system/lib64/libcutils.so";
#else
        "/system/lib/libcutils.so";
#endif
    void* libcutils = ::dlopen(libcutils_path, RTLD_NOW | RTLD_LOCAL);
    const auto create_region = libcutils == nullptr ? nullptr
        : reinterpret_cast<AshmemCreateRegion>(
              ::dlsym(libcutils, "ashmem_create_region"));
    const auto set_prot = libcutils == nullptr ? nullptr
        : reinterpret_cast<AshmemSetProtRegion>(
              ::dlsym(libcutils, "ashmem_set_prot_region"));
    if (create_region == nullptr || set_prot == nullptr) {
        SI_LOGE("cannot resolve ashmem helpers from %s", libcutils_path);
        if (libcutils != nullptr) ::dlclose(libcutils);
        ::close(source_fd);
        return false;
    }

    const auto size = static_cast<size_t>(source_size);
    const int cache_fd = create_region("classes.dex", size);
    if (cache_fd < 0) {
        SI_LOGE("ashmem_create_region %s failed with %d: %s", "classes.dex",
                errno, std::strerror(errno));
        ::dlclose(libcutils);
        ::close(source_fd);
        return false;
    }
    void* source = ::mmap(nullptr, size, PROT_READ, MAP_PRIVATE, source_fd, 0);
    void* cache = ::mmap(nullptr, size, PROT_READ | PROT_WRITE, MAP_SHARED,
                         cache_fd, 0);
    if (source == MAP_FAILED || cache == MAP_FAILED) {
        SI_LOGE("mmap failed with %d: %s", errno, std::strerror(errno));
        if (source != MAP_FAILED) ::munmap(source, size);
        if (cache != MAP_FAILED) ::munmap(cache, size);
        ::close(cache_fd);
        ::dlclose(libcutils);
        ::close(source_fd);
        return false;
    }
    std::memcpy(cache, source, size);
    ::munmap(cache, size);
    ::munmap(source, size);
    ::close(source_fd);
    if (set_prot(cache_fd, PROT_READ) != 0) {
        SI_LOGE("ashmem_set_prot_region failed with %d: %s", errno,
                std::strerror(errno));
        ::close(cache_fd);
        ::dlclose(libcutils);
        return false;
    }
    ::dlclose(libcutils);
    dex_cache_fd = cache_fd;
    dex_cache_size = static_cast<DexSize>(source_size);
    return true;
}

bool serve_dex(int client_fd) {
    std::lock_guard lock(dex_cache_mutex);
    if (dex_cache_fd < 0 && !create_dex_cache()) return false;
    SI_LOGI("Companion: dex fd is %d", dex_cache_fd);
    return send_file_descriptor(client_fd, dex_cache_fd) &&
           write_wire_int32(client_fd, dex_cache_size);
}

void serve_enabled_check(int client_fd) {
    std::int32_t uid = -1;
    if (!read_wire_int32(client_fd, uid) || uid < 0) {
        return;
    }
    const auto marker = enabled_marker_path(static_cast<std::uint32_t>(uid));
    write_wire_int32(client_fd, ::access(marker.c_str(), F_OK) == 0 ? 1 : 0);
}

bool serve_bridge_transaction(int client_fd) {
    const int descriptor = ::open(kBridgeTransactionPath.data(),
                                  O_RDONLY | O_CLOEXEC);
    if (descriptor < 0) return false;
    std::array<std::byte, kWireInt32Size> bytes{};
    const bool read = read_exact(descriptor, bytes);
    ::close(descriptor);
    if (!read || !is_bridge_transaction(decode_wire_int32(bytes))) {
        return false;
    }
    return write_exact(client_fd, bytes);
}

}  // namespace

void handle_companion_client(int client_fd) {
    for (;;) {
        std::array<std::byte, kWireInt32Size> command_bytes{};
        if (!read_exact(client_fd, command_bytes)) return;
        const auto command = decode_companion_command(command_bytes);
        if (!command || *command == CompanionCommand::finish) return;
        switch (*command) {
            case CompanionCommand::finish:
                return;
            case CompanionCommand::get_dex:
                if (!serve_dex(client_fd)) return;
                break;
            case CompanionCommand::check_enabled_for_uid:
                serve_enabled_check(client_fd);
                break;
            case CompanionCommand::get_bridge_transaction:
                if (!serve_bridge_transaction(client_fd)) return;
                break;
        }
    }
}

}  // namespace storage_isolation::android_adapter

#include <zygisk.hpp>
REGISTER_ZYGISK_COMPANION(
    storage_isolation::android_adapter::handle_companion_client)
