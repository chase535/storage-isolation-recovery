#if defined(__ANDROID__) && defined(STORAGE_ISOLATION_BUILD_STARTER)

#include "storage_isolation/fd_transport.hpp"
#include "storage_isolation/paths.hpp"
#include "storage_isolation/protocol.hpp"

#if !defined(NDEBUG)
#include <android/log.h>
#include <cstring>
#endif
#include <array>
#include <cerrno>
#include <cstdio>
#include <dirent.h>
#include <fcntl.h>
#include <optional>
#include <string>
#include <string_view>
#include <sys/mount.h>
#include <sys/random.h>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>

namespace si = storage_isolation;

namespace {

#if !defined(NDEBUG)
constexpr char kLogTag[] = "StorageRedirectStarter";
#endif

void log_error(const char* operation) {
#if defined(NDEBUG)
    (void) operation;
#else
    __android_log_print(ANDROID_LOG_ERROR, kLogTag, "%s failed: %d (%s)",
                        operation, errno, std::strerror(errno));
#endif
}

bool process_exists_with_name(std::string_view expected) {
    DIR* proc = ::opendir("/proc");
    if (proc == nullptr) {
        return false;
    }
    bool found = false;
    while (const auto* entry = ::readdir(proc)) {
        int pid = 0;
        char tail = 0;
        if (std::sscanf(entry->d_name, "%d%c", &pid, &tail) != 1 ||
            pid == ::getpid()) {
            continue;
        }
        char path[64]{};
        std::snprintf(path, sizeof(path), "/proc/%d/cmdline", pid);
        const int fd = ::open(path, O_RDONLY | O_CLOEXEC);
        if (fd < 0) {
            continue;
        }
        std::array<char, 64> command{};
        const auto size = ::read(fd, command.data(), command.size() - 1);
        ::close(fd);
        if (size > 0 && std::string_view(command.data()) == expected) {
            found = true;
            break;
        }
    }
    ::closedir(proc);
    return found;
}

bool prepare_runtime_directory() {
    const char* path = si::kRuntimeStateDirectory.data();

    // Remove the tmpfs used by older releases. The runtime state only contains
    // per-UID marker files, so a private on-disk directory has the same protocol
    // semantics without adding a mount visible in application mountinfo.
    if (::umount2(path, MNT_DETACH) != 0 && errno != EINVAL && errno != ENOENT) {
        log_error("umount runtime state");
    }

    if (DIR* directory = ::opendir(path)) {
        const int descriptor = ::dirfd(directory);
        while (const auto* entry = ::readdir(directory)) {
            if (entry->d_name[0] == '.' &&
                (entry->d_name[1] == '\0' ||
                 (entry->d_name[1] == '.' && entry->d_name[2] == '\0'))) {
                continue;
            }
            if (::unlinkat(descriptor, entry->d_name, 0) != 0) {
                log_error("remove runtime marker");
            }
        }
        ::closedir(directory);
    } else if (errno != ENOENT) {
        log_error("open runtime state");
    }

    if (::mkdir(path, 0700) != 0 && errno != EEXIST) {
        log_error("mkdir runtime state");
        return false;
    }
    if (::chmod(path, 0700) != 0) {
        log_error("chmod runtime state");
        return false;
    }
    return true;
}

bool create_bridge_transaction() {
    std::uint32_t random = 0;
    auto* destination = reinterpret_cast<std::byte*>(&random);
    std::size_t offset = 0;
    while (offset < sizeof(random)) {
        const auto count = ::getrandom(destination + offset,
                                       sizeof(random) - offset, 0);
        if (count < 0) {
            if (errno == EINTR) continue;
            log_error("generate bridge transaction");
            return false;
        }
        if (count == 0) return false;
        offset += static_cast<std::size_t>(count);
    }

    const auto bytes = si::encode_wire_int32(
        si::bridge_transaction_from_random(random));
    const int descriptor = ::open(si::kBridgeTransactionPath.data(),
                                  O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC,
                                  0600);
    if (descriptor < 0) {
        log_error("create bridge transaction");
        return false;
    }
    const bool written = si::write_exact(descriptor, bytes);
    const int close_result = ::close(descriptor);
    if (!written || close_result != 0) {
        log_error("write bridge transaction");
        (void) ::unlink(si::kBridgeTransactionPath.data());
        return false;
    }
    return true;
}

}  // namespace

int main() {
    (void) ::daemon(0, 0);
    if (!prepare_runtime_directory()) return 1;
    if (!create_bridge_transaction()) return 1;

    const pid_t child = ::fork();
    if (child > 0) return 0;
    if (child < 0) return 1;

#if defined(__LP64__)
    constexpr std::string_view zygote_name = "zygote64";
#else
    constexpr std::string_view zygote_name = "zygote";
#endif
    while (!process_exists_with_name(zygote_name)) {
        ::sleep(1);
    }

    std::optional<std::string> daemon_path;
    while (!daemon_path) {
        DIR* directory = ::opendir(si::kDaemonDirectory.data());
        if (directory == nullptr) {
            ::sleep(1);
            continue;
        }
        std::vector<std::string> owned_names;
        while (const auto* entry = ::readdir(directory)) {
            if (entry->d_type == DT_REG) {
                owned_names.emplace_back(entry->d_name);
            }
        }
        ::closedir(directory);
        std::vector<std::string_view> names;
        names.reserve(owned_names.size());
        for (const auto& name : owned_names) {
            names.emplace_back(name);
        }
        daemon_path = si::select_latest_daemon(names);
        if (!daemon_path) ::sleep(1);
    }

    ::execl(daemon_path->c_str(), daemon_path->c_str(), "--from-zygisk",
            static_cast<char*>(nullptr));
    log_error("exec daemon");
    return 1;
}

#endif  // __ANDROID__ && STORAGE_ISOLATION_BUILD_STARTER
