#pragma once

#include <cstddef>
#include <span>

namespace storage_isolation::recovered {

// EINTR-safe, short-I/O-safe helpers. A clean EOF before any byte is read
// returns false; an EOF in the middle of a frame also returns false.
bool read_exact(int fd, std::span<std::byte> destination);
bool write_exact(int fd, std::span<const std::byte> source);

// Sends one descriptor over an already-connected AF_UNIX socket.  The one-byte
// payload is deliberate: SCM_RIGHTS ancillary data must accompany ordinary
// data on portable Unix implementations.
bool send_file_descriptor(int socket_fd, int descriptor);

// Returns the received descriptor, or -1 on malformed input / I/O failure.
// Any extra descriptors in a malformed frame are closed before returning.
int receive_file_descriptor(int socket_fd);

}  // namespace storage_isolation::recovered
