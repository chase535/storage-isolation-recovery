#pragma once

#include <cerrno>
#include <fcntl.h>
#include <string_view>

namespace storage_isolation {

inline constexpr int kFileEventSuccess = 0x01;
inline constexpr int kFileEventFailure = 0x02;
inline constexpr int kFileEventCreate = 0x04;
inline constexpr int kFileEventIsolation = 0x10;
inline constexpr int kFileEventAlreadyExists = 0x20;

class PreserveErrno final {
public:
    PreserveErrno() noexcept : value_(errno) {}
    PreserveErrno(const PreserveErrno&) = delete;
    PreserveErrno& operator=(const PreserveErrno&) = delete;
    ~PreserveErrno() { errno = value_; }

    [[nodiscard]] int value() const noexcept { return value_; }

private:
    int value_;
};

[[nodiscard]] inline int file_event_flags(
    int result, int error_number, int open_flags,
    bool record_already_exists, bool isolation_enabled) noexcept {
    int event_flags = result < 0 ? kFileEventFailure : kFileEventSuccess;
    if ((open_flags & O_CREAT) != 0) event_flags |= kFileEventCreate;
    if (result < 0 && record_already_exists && error_number == EEXIST) {
        event_flags |= kFileEventAlreadyExists;
    }
    if (isolation_enabled) event_flags |= kFileEventIsolation;
    return event_flags;
}

[[nodiscard]] inline bool should_retry_oplus_download(
    int result, int error_number, int open_flags,
    std::string_view path) noexcept {
    constexpr std::string_view suffix = ".oplusdownload";
    return result < 0 && error_number == EEXIST &&
           (open_flags & O_EXCL) != 0 && path.ends_with(suffix);
}

}  // namespace storage_isolation
