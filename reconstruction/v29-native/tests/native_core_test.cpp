#include "storage_isolation/arguments.hpp"
#include "storage_isolation/fd_transport.hpp"
#include "storage_isolation/paths.hpp"
#include "storage_isolation/protocol.hpp"

#include <array>
#include <cassert>
#include <cstddef>
#include <cstdint>
#include <fcntl.h>
#include <span>
#include <string_view>
#include <sys/socket.h>
#include <unistd.h>

namespace recovered = storage_isolation::recovered;

namespace {

void protocol_test() {
    const auto get_dex = recovered::encode_wire_int32(1);
    assert(get_dex == (std::array<std::byte, 4>{
                          std::byte{1}, std::byte{0}, std::byte{0},
                          std::byte{0}}));
    assert(recovered::decode_companion_command(get_dex) ==
           recovered::CompanionCommand::get_dex);

    const auto check = recovered::encode_wire_int32(2);
    assert(recovered::decode_companion_command(check) ==
           recovered::CompanionCommand::check_enabled_for_uid);
    assert(!recovered::decode_companion_command(
        recovered::encode_wire_int32(3)));
    assert(recovered::decode_wire_int32(
               recovered::encode_wire_int32(-1234567)) == -1234567);
    assert(recovered::decode_enabled_response(
        recovered::encode_enabled_response(true)));
    assert(!recovered::decode_enabled_response(
        recovered::encode_enabled_response(false)));
}

void arguments_test() {
    constexpr std::array args{
        std::string_view{"--version-code=89"},
        std::string_view{"--enable-isolation"},
        std::string_view{"--enable-file-monitor"},
        std::string_view{"--enable-fix-rename"},
        std::string_view{"--enable-media-provider-hook"},
        std::string_view{"--enable-media-provider-file-monitor"},
        std::string_view{"--enable-download-provider-hook"},
        std::string_view{"--enable-isolation"},
    };
    const auto options = recovered::parse_feature_options(args);
    assert(options.isolation);
    assert(options.file_monitor);
    assert(options.fix_rename);
    assert(options.media_provider_hook);
    assert(options.media_provider_file_monitor);
    assert(options.download_provider_hook);
    assert(recovered::is_feature_option("--enable-isolation"));
    assert(!recovered::is_feature_option("--variant=zygisk"));
}

void paths_test() {
    assert(recovered::enabled_marker_path(10234) ==
           "/data/adb/storage-isolation/.tmp/10234");

    assert(recovered::parse_daemon_candidate("daemon-v348")->version == 348);
    assert(!recovered::parse_daemon_candidate("daemon-v"));
    assert(!recovered::parse_daemon_candidate("daemon-v0"));
    assert(!recovered::parse_daemon_candidate("daemon-v12.old"));
    assert(!recovered::parse_daemon_candidate("not-daemon-v99"));

    constexpr std::array names{
        std::string_view{"."}, std::string_view{"daemon-v89"},
        std::string_view{"daemon-v348"},
        std::string_view{"daemon-v347"}, std::string_view{"main.dex"},
    };
    assert(recovered::select_latest_daemon(names) ==
           "/data/adb/storage-isolation/bin/daemon-v348");

    const auto legacy =
        recovered::parse_app_data_path("/data/data/com.example.app");
    assert((legacy == recovered::AppDataLocation{
                          0, "com.example.app", std::nullopt}));

    const auto user =
        recovered::parse_app_data_path("/data/user/10/com.example.app");
    assert((user == recovered::AppDataLocation{
                        10, "com.example.app", std::nullopt}));

    const auto adopted = recovered::parse_app_data_path(
        "/mnt/expand/0123-4567/user/11/com.example.app");
    assert((adopted == recovered::AppDataLocation{
                           11, "com.example.app", "0123-4567"}));

    assert(!recovered::parse_app_data_path(
        "/data/user/not-a-number/com.example.app"));
    assert(!recovered::parse_app_data_path(
        "/data/user/0/com.example.app/extra"));
    assert(!recovered::parse_app_data_path("relative/path"));
    assert(!recovered::parse_app_data_path("/data/user/0/../escape"));
}

void descriptor_transport_test() {
    int sockets[2]{};
    assert(::socketpair(AF_UNIX, SOCK_STREAM, 0, sockets) == 0);
    const int source = ::open("/dev/null", O_RDONLY | O_CLOEXEC);
    assert(source >= 0);
    assert(recovered::send_file_descriptor(sockets[0], source));
    const int received = recovered::receive_file_descriptor(sockets[1]);
    assert(received >= 0);
    assert((::fcntl(received, F_GETFD) & FD_CLOEXEC) != 0);
    ::close(received);
    ::close(source);
    ::close(sockets[0]);
    ::close(sockets[1]);

    assert(::socketpair(AF_UNIX, SOCK_STREAM, 0, sockets) == 0);
    constexpr std::array<std::byte, 1> ordinary_payload{std::byte{0}};
    assert(recovered::write_exact(sockets[0], ordinary_payload));
    assert(recovered::receive_file_descriptor(sockets[1]) == -1);
    ::close(sockets[0]);
    ::close(sockets[1]);
}

void exact_io_test() {
    int descriptors[2]{};
    assert(::pipe(descriptors) == 0);
    const auto expected = recovered::encode_wire_int32(89);
    assert(recovered::write_exact(descriptors[1], expected));
    std::array<std::byte, 4> actual{};
    assert(recovered::read_exact(descriptors[0], actual));
    assert(actual == expected);
    ::close(descriptors[1]);
    std::array<std::byte, 1> after_eof{};
    assert(!recovered::read_exact(descriptors[0], after_eof));
    ::close(descriptors[0]);
}

}  // namespace

int main() {
    protocol_test();
    arguments_test();
    paths_test();
    descriptor_transport_test();
    exact_io_test();
}
