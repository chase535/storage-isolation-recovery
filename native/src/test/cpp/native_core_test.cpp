#include "storage_isolation/arguments.hpp"
#include "storage_isolation/android_compatibility.hpp"
#include "storage_isolation/fd_transport.hpp"
#include "storage_isolation/file_hook_policy.hpp"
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

namespace si = storage_isolation;

namespace {

void protocol_test() {
    static_assert(static_cast<std::int32_t>(
                      si::CoreTransaction::insert_file_monitor) == 10001);
    static_assert(static_cast<std::int32_t>(
                      si::CoreTransaction::check_process) == 10005);
    static_assert(static_cast<std::int32_t>(
                      si::CoreTransaction::insert_media_file_monitor) ==
                  10006);
    static_assert(si::kModuleVersionCode == 89);

    const auto get_dex = si::encode_wire_int32(1);
    assert(get_dex == (std::array<std::byte, 4>{
                          std::byte{1}, std::byte{0}, std::byte{0},
                          std::byte{0}}));
    assert(si::decode_companion_command(get_dex) ==
           si::CompanionCommand::get_dex);

    const auto finish = si::encode_wire_int32(0);
    assert(si::decode_companion_command(finish) ==
           si::CompanionCommand::finish);

    const auto check = si::encode_wire_int32(2);
    assert(si::decode_companion_command(check) ==
           si::CompanionCommand::check_enabled_for_uid);
    const auto bridge = si::encode_wire_int32(3);
    assert(si::decode_companion_command(bridge) ==
           si::CompanionCommand::get_bridge_transaction);
    assert(!si::decode_companion_command(si::encode_wire_int32(4)));
    assert(si::is_bridge_transaction(
        si::bridge_transaction_from_random(0x12345678U)));
    assert(si::bridge_transaction_from_random(0U) == 0x60000000);
    assert(si::bridge_transaction_from_random(0xffffffffU) == 0x7fffffff);
    assert(si::decode_wire_int32(
               si::encode_wire_int32(-1234567)) == -1234567);
    assert(si::decode_enabled_response(
        si::encode_enabled_response(true)));
    assert(!si::decode_enabled_response(
        si::encode_enabled_response(false)));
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
    const auto options = si::parse_feature_options(args);
    assert(options.isolation);
    assert(options.file_monitor);
    assert(options.fix_rename);
    assert(options.media_provider_hook);
    assert(options.media_provider_file_monitor);
    assert(options.download_provider_hook);
    assert(si::is_feature_option("--enable-isolation"));
    assert(!si::is_feature_option("--variant=zygisk"));
}

void file_hook_policy_test() {
    errno = EIO;
    {
        const si::PreserveErrno saved_errno;
        assert(saved_errno.value() == EIO);
        errno = EINVAL;
    }
    assert(errno == EIO);

    assert(si::file_event_flags(3, 0, 0, false, false) ==
           si::kFileEventSuccess);
    assert(si::file_event_flags(-1, EACCES, 0, false, false) ==
           si::kFileEventFailure);
    assert(si::file_event_flags(3, 0, O_CREAT, false, false) ==
           (si::kFileEventSuccess | si::kFileEventCreate));
    assert(si::file_event_flags(-1, EACCES, O_CREAT, false, false) ==
           (si::kFileEventFailure | si::kFileEventCreate));
    assert(si::file_event_flags(-1, EEXIST, 0, true, false) ==
           (si::kFileEventFailure | si::kFileEventAlreadyExists));
    assert(si::file_event_flags(-1, EEXIST, O_CREAT, true, true) ==
           (si::kFileEventFailure | si::kFileEventCreate |
            si::kFileEventIsolation | si::kFileEventAlreadyExists));

    constexpr int exclusive_create = O_WRONLY | O_CREAT | O_EXCL;
    assert(si::should_retry_oplus_download(
        -1, EEXIST, exclusive_create, "/storage/a.oplusdownload"));
    assert(!si::should_retry_oplus_download(
        -1, EEXIST, exclusive_create,
        "/storage/a.oplusdownload.partial"));
    assert(!si::should_retry_oplus_download(
        -1, EEXIST, exclusive_create,
        "/storage/.oplusdownload/a"));
    assert(!si::should_retry_oplus_download(
        -1, EACCES, exclusive_create, "/storage/a.oplusdownload"));
    assert(!si::should_retry_oplus_download(
        -1, EEXIST, O_WRONLY | O_CREAT, "/storage/a.oplusdownload"));
    assert(!si::should_retry_oplus_download(
        3, EEXIST, exclusive_create, "/storage/a.oplusdownload"));
    assert(errno == EIO);
}

void android_11_to_17_compatibility_test() {
    using si::MediaFuseMethodKind;
    using si::MediaFuseOpenContract;

    for (int api_level = 30; api_level <= 37; ++api_level) {
        (void) api_level;
        assert(si::file_hook_library_pattern() ==
               ".*/libopenjdkd*\\.so$");
    }

    assert(si::classify_media_fuse_method(
               "insertFileIfNecessaryForFuse",
               "(Ljava/lang/String;I)I") ==
           MediaFuseMethodKind::insert_file_status);
    // Android 11 AOSP, plus the two-argument contract found on early/vendor
    // builds that the recovered v29 hook originally recognized.
    assert(si::classify_media_fuse_method(
               "isOpenAllowedForFuse",
               "(Ljava/lang/String;IZ)I") ==
           MediaFuseMethodKind::open_status);
    assert(si::classify_media_fuse_method(
               "isOpenAllowedForFuse",
               "(Ljava/lang/String;I)I") ==
           MediaFuseMethodKind::open_status);
    // Stable AOSP contract from Android 12 through Android 17.
    assert(si::classify_media_fuse_method(
               "onFileOpenForFuse",
               "(Ljava/lang/String;Ljava/lang/String;IIIZZZ)"
               "Lcom/android/providers/media/FileOpenResult;") ==
           MediaFuseMethodKind::open_result);
    assert(si::classify_media_fuse_method(
               "onFileOpenForFuse", "(Ljava/lang/String;I)I") ==
           MediaFuseMethodKind::unknown);

    assert(si::media_fuse_open_contract(29) ==
           MediaFuseOpenContract::unavailable);
    assert(si::media_fuse_open_contract(30) ==
           MediaFuseOpenContract::status);
    for (int api_level = 31; api_level <= 37; ++api_level) {
        assert(si::media_fuse_open_contract(api_level) ==
               MediaFuseOpenContract::file_open_result);
    }
    // Do not impose an artificial maximum: a Mainline MediaProvider with the
    // stable result contract remains usable on later platform SDKs.
    assert(si::media_fuse_open_contract(100) ==
           MediaFuseOpenContract::file_open_result);
}

void paths_test() {
    assert(si::enabled_marker_path(10234) ==
           "/data/adb/storage-isolation/.tmp/10234");

    assert(si::parse_daemon_candidate("daemon-v348")->version == 348);
    assert(!si::parse_daemon_candidate("daemon-v"));
    assert(!si::parse_daemon_candidate("daemon-v0"));
    assert(si::parse_daemon_candidate("daemon-v12.old")->version == 12);
    assert(!si::parse_daemon_candidate("not-daemon-v99"));

    constexpr std::array names{
        std::string_view{"."}, std::string_view{"daemon-v89"},
        std::string_view{"daemon-v348"},
        std::string_view{"daemon-v347"}, std::string_view{"main.dex"},
    };
    assert(si::select_latest_daemon(names) ==
           "/data/adb/storage-isolation/bin/daemon-v348");

    const auto legacy =
        si::parse_app_data_path("/data/data/com.example.app");
    assert((legacy == si::AppDataLocation{
                          0, "com.example.app", std::nullopt}));

    const auto user =
        si::parse_app_data_path("/data/user/10/com.example.app");
    assert((user == si::AppDataLocation{
                        10, "com.example.app", std::nullopt}));

    const auto adopted = si::parse_app_data_path(
        "/mnt/expand/0123-4567/user/11/com.example.app");
    assert((adopted == si::AppDataLocation{
                           11, "com.example.app", "0123-4567"}));

    assert(!si::parse_app_data_path(
        "/data/user/not-a-number/com.example.app"));
    assert(!si::parse_app_data_path(
        "/data/user/0/com.example.app/extra"));
    assert(!si::parse_app_data_path("relative/path"));
    assert(!si::parse_app_data_path("/data/user/0/../escape"));
}

void descriptor_transport_test() {
    int sockets[2]{};
    assert(::socketpair(AF_UNIX, SOCK_STREAM, 0, sockets) == 0);
    const int source = ::open("/dev/null", O_RDONLY | O_CLOEXEC);
    assert(source >= 0);
    assert(si::send_file_descriptor(sockets[0], source));
    const int received = si::receive_file_descriptor(sockets[1]);
    assert(received >= 0);
    assert((::fcntl(received, F_GETFD) & FD_CLOEXEC) != 0);
    ::close(received);
    ::close(source);
    ::close(sockets[0]);
    ::close(sockets[1]);

    assert(::socketpair(AF_UNIX, SOCK_STREAM, 0, sockets) == 0);
    constexpr std::array<std::byte, 1> ordinary_payload{std::byte{0}};
    assert(si::write_exact(sockets[0], ordinary_payload));
    assert(si::receive_file_descriptor(sockets[1]) == -1);
    ::close(sockets[0]);
    ::close(sockets[1]);
}

void exact_io_test() {
    int descriptors[2]{};
    assert(::pipe(descriptors) == 0);
    const auto expected = si::encode_wire_int32(89);
    assert(si::write_exact(descriptors[1], expected));
    std::array<std::byte, 4> actual{};
    assert(si::read_exact(descriptors[0], actual));
    assert(actual == expected);
    ::close(descriptors[1]);
    std::array<std::byte, 1> after_eof{};
    assert(!si::read_exact(descriptors[0], after_eof));
    ::close(descriptors[0]);
}

}  // namespace

int main() {
    protocol_test();
    arguments_test();
    file_hook_policy_test();
    android_11_to_17_compatibility_test();
    paths_test();
    descriptor_transport_test();
    exact_io_test();
}
