#if defined(__ANDROID__) && defined(STORAGE_ISOLATION_BUILD_STARTER)

#include "storage_isolation/paths.hpp"

#include <android/log.h>
#include <array>
#include <cerrno>
#include <cstdio>
#include <cstring>
#include <dirent.h>
#include <fcntl.h>
#include <optional>
#include <string>
#include <string_view>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>

namespace si = storage_isolation;

namespace {

constexpr char kLogTag[] = "StorageRedirectStarter";

void log_error(const char* operation) {
    __android_log_print(ANDROID_LOG_ERROR, kLogTag, "%s failed: %d (%s)",
                        operation, errno, std::strerror(errno));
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

void detect_kernel_su() {
    std::array<char, 4096> executable{};
    const ssize_t length = ::readlink("/proc/self/exe", executable.data(),
                                      executable.size() - 1);
    if (length < 0) {
        log_error("readlink");
        return;
    }
    executable[static_cast<std::size_t>(length)] = '\0';
    if (std::strstr(executable.data(), "zygisksu") != nullptr) {
        __android_log_print(ANDROID_LOG_INFO, kLogTag,
                            "KernelSU detected!");
    } else {
        __android_log_print(ANDROID_LOG_WARN, kLogTag,
                            "KernelSU not found, should be Magisk!");
    }
}

void prepare_runtime_directory() {
    if (::umount(si::kRuntimeStateDirectory.data()) != 0) {
        log_error("umount runtime state");
    }
    if (::unlink(si::kRuntimeStateDirectory.data()) != 0) {
        log_error("unlink runtime state");
    }
    if (::mkdir(si::kRuntimeStateDirectory.data(), 0755) != 0) {
        log_error("mkdir runtime state");
    }
    if (::mount("tmpfs", si::kRuntimeStateDirectory.data(), "tmpfs", 0,
                "mode=0755") != 0) {
        log_error("mount runtime state tmpfs");
    }
}

}  // namespace

int main() {
    (void) ::daemon(0, 0);
    detect_kernel_su();
    prepare_runtime_directory();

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
