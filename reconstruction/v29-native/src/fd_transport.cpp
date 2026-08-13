#include "storage_isolation/fd_transport.hpp"

#include <cerrno>
#include <cstdint>
#include <sys/socket.h>
#include <unistd.h>

namespace storage_isolation::recovered {

bool read_exact(int fd, std::span<std::byte> destination) {
    std::size_t offset = 0;
    while (offset < destination.size()) {
        const auto size = ::read(fd, destination.data() + offset,
                                 destination.size() - offset);
        if (size == 0) {
            return false;
        }
        if (size < 0) {
            if (errno == EINTR) {
                continue;
            }
            return false;
        }
        offset += static_cast<std::size_t>(size);
    }
    return true;
}

bool write_exact(int fd, std::span<const std::byte> source) {
    std::size_t offset = 0;
    while (offset < source.size()) {
        const auto size = ::write(fd, source.data() + offset,
                                  source.size() - offset);
        if (size < 0) {
            if (errno == EINTR) {
                continue;
            }
            return false;
        }
        if (size == 0) {
            return false;
        }
        offset += static_cast<std::size_t>(size);
    }
    return true;
}

bool send_file_descriptor(int socket_fd, int descriptor) {
    if (descriptor < 0) {
        return false;
    }

    std::uint8_t payload = 0;
    iovec vector{&payload, sizeof(payload)};
    alignas(cmsghdr) std::byte control[CMSG_SPACE(sizeof(int))]{};

    msghdr message{};
    message.msg_iov = &vector;
    message.msg_iovlen = 1;
    message.msg_control = control;
    message.msg_controllen = sizeof(control);

    auto* header = CMSG_FIRSTHDR(&message);
    header->cmsg_level = SOL_SOCKET;
    header->cmsg_type = SCM_RIGHTS;
    header->cmsg_len = CMSG_LEN(sizeof(int));
    *reinterpret_cast<int*>(CMSG_DATA(header)) = descriptor;

    while (true) {
        if (::sendmsg(socket_fd, &message, 0) == 1) {
            return true;
        }
        if (errno != EINTR) {
            return false;
        }
    }
}

int receive_file_descriptor(int socket_fd) {
    std::uint8_t payload = 0;
    iovec vector{&payload, sizeof(payload)};
    alignas(cmsghdr) std::byte control[CMSG_SPACE(sizeof(int) * 4)]{};

    msghdr message{};
    message.msg_iov = &vector;
    message.msg_iovlen = 1;
    message.msg_control = control;
    message.msg_controllen = sizeof(control);

    ssize_t received;
    do {
        received = ::recvmsg(socket_fd, &message, MSG_CMSG_CLOEXEC);
    } while (received < 0 && errno == EINTR);
    int result = -1;
    for (auto* header = CMSG_FIRSTHDR(&message); header != nullptr;
         header = CMSG_NXTHDR(&message, header)) {
        if (header->cmsg_level != SOL_SOCKET ||
            header->cmsg_type != SCM_RIGHTS ||
            header->cmsg_len < CMSG_LEN(sizeof(int))) {
            continue;
        }
        const auto count =
            (header->cmsg_len - CMSG_LEN(0)) / sizeof(int);
        const auto* descriptors =
            reinterpret_cast<const int*>(CMSG_DATA(header));
        for (std::size_t index = 0; index < count; ++index) {
            if (result == -1) {
                result = descriptors[index];
            } else {
                ::close(descriptors[index]);
            }
        }
    }
    if (received != 1 || (message.msg_flags & (MSG_CTRUNC | MSG_TRUNC)) != 0) {
        if (result >= 0) {
            ::close(result);
        }
        return -1;
    }
    return result;
}

}  // namespace storage_isolation::recovered
