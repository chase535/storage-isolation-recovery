// Zygisk/API-v2 integration outline reconstructed from the v29 release.
//
// This is a deliberately non-registering skeleton. The stripped binary proves
// the exported zygisk_module_entry and zygisk_companion_entry symbols, but the
// original ModuleBase class name, member layout and most hook bodies cannot be
// recovered. Keeping the uncertain seam behind RuntimeHooks prevents guessed
// ART/JNI details from contaminating the verified protocol core.

#include "storage_isolation/arguments.hpp"
#include "storage_isolation/fd_transport.hpp"
#include "storage_isolation/protocol.hpp"

#include <array>
#include <cstddef>
#include <cstdint>
#include <span>
#include <string_view>
#include <unistd.h>

namespace storage_isolation::recovered::android_adapter {

inline constexpr int kModuleVersionCode = 89;
inline constexpr std::string_view kModuleVersionName = "v29.0.1";
inline constexpr std::string_view kVariant = "zygisk";

inline constexpr std::string_view kSystemProcessClass =
    "rikka/storageisolation/SystemProcess";
inline constexpr std::string_view kMediaProviderProcessClass =
    "rikka/storageisolation/MediaProviderProcess";
inline constexpr std::string_view kDownloadProviderProcessClass =
    "rikka/storageisolation/DownloadProviderProcess";

struct DexHandle {
    int descriptor = -1;
    DexSize size = 0;
};

class RuntimeHooks {
public:
    virtual ~RuntimeHooks() = default;

    // Connect using zygisk::Api::connectCompanion().
    virtual int connect_companion() = 0;

    // Install the recovered DEX through InMemoryDexClassLoader (new Android) or
    // DexClassLoader + /data/system/storage-isolation/{main.dex,oat} (fallback).
    virtual bool install_dex(const DexHandle& dex) = 0;

    // Resolve the class and invoke static main(String[]).
    virtual bool invoke_main(std::string_view slash_class_name,
                             std::span<const std::string_view> args) = 0;

    // v29 additionally replaces Binder.execTransact for system_server and
    // hooks MediaProvider FUSE / libc file calls. These ABI-sensitive bodies
    // require device/API-specific validation and are intentionally unresolved.
    virtual bool install_system_server_hooks() = 0;
    virtual bool install_media_provider_hooks() = 0;
    virtual bool install_download_provider_hooks() = 0;
};

bool request_dex(RuntimeHooks& runtime, DexHandle& result) {
    const int socket = runtime.connect_companion();
    if (socket < 0) {
        return false;
    }
    const auto command = encode_wire_int32(
        static_cast<std::int32_t>(CompanionCommand::get_dex));
    if (!write_exact(socket, command)) {
        ::close(socket);
        return false;
    }
    result.descriptor = receive_file_descriptor(socket);
    std::array<std::byte, kWireInt32Size> size{};
    if (result.descriptor < 0 || !read_exact(socket, size)) {
        if (result.descriptor >= 0) {
            ::close(result.descriptor);
            result.descriptor = -1;
        }
        ::close(socket);
        return false;
    }
    ::close(socket);
    result.size = decode_wire_int32(size);
    if (result.size <= 0) {
        ::close(result.descriptor);
        result.descriptor = -1;
        return false;
    }
    return true;
}

bool request_uid_enabled(RuntimeHooks& runtime, std::uint32_t uid) {
    const int socket = runtime.connect_companion();
    if (socket < 0) {
        return false;
    }
    const auto command = encode_wire_int32(static_cast<std::int32_t>(
        CompanionCommand::check_enabled_for_uid));
    const auto uid_bytes = encode_wire_int32(static_cast<std::int32_t>(uid));
    std::array<std::byte, kWireInt32Size> reply{};
    const bool enabled =
        write_exact(socket, command) && write_exact(socket, uid_bytes) &&
        read_exact(socket, reply) && decode_enabled_response(reply);
    ::close(socket);
    return enabled;
}

// High-confidence system_server launch sequence. Ownership/closing of the DEX
// descriptor is left to RuntimeHooks so its class-loader implementation can
// choose the correct lifetime.
bool start_system_process(RuntimeHooks& runtime) {
    DexHandle dex;
    if (!request_dex(runtime, dex) || !runtime.install_dex(dex) ||
        !runtime.install_system_server_hooks()) {
        return false;
    }
    constexpr std::array args{
        std::string_view{"--variant=zygisk"},
        std::string_view{"--version-name=v29.0.1"},
        std::string_view{"--version-code=89"},
    };
    return runtime.invoke_main(kSystemProcessClass, args);
}

}  // namespace storage_isolation::recovered::android_adapter
