#include "android_runtime.hpp"

#include "logging.hpp"
#include "storage_isolation/paths.hpp"

#include <dlfcn.h>
#include <elf.h>
#include <fcntl.h>
#include <link.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/system_properties.h>
#include <unistd.h>

#include <cerrno>
#include <cstddef>
#include <cstdlib>
#include <cstdio>
#include <cstring>

namespace storage_isolation::android_runtime {
namespace {

bool write_all(int descriptor, const void* data, std::size_t size) {
    const auto* bytes = static_cast<const std::byte*>(data);
    while (size != 0U) {
        const auto written = ::write(descriptor, bytes, size);
        if (written < 0) {
            if (errno == EINTR) continue;
            return false;
        }
        if (written == 0) return false;
        bytes += written;
        size -= static_cast<std::size_t>(written);
    }
    return true;
}

jobject system_class_loader(JNIEnv* env) {
    jclass type = env->FindClass("java/lang/ClassLoader");
    if (type == nullptr) return nullptr;
    const jmethodID method = env->GetStaticMethodID(
        type, "getSystemClassLoader", "()Ljava/lang/ClassLoader;");
    jobject result = method ? env->CallStaticObjectMethod(type, method) : nullptr;
    env->DeleteLocalRef(type);
    return result;
}

std::uint32_t gnu_hash(const char* name) {
    std::uint32_t hash = 5381;
    while (*name != '\0') {
        hash += (hash << 5U) + static_cast<unsigned char>(*name++);
    }
    return hash;
}

std::uint32_t elf_hash(const char* name) {
    std::uint32_t hash = 0;
    while (*name != '\0') {
        hash = (hash << 4U) + static_cast<unsigned char>(*name++);
        const std::uint32_t high = hash & 0xf0000000U;
        hash ^= high;
        hash ^= high >> 24U;
    }
    return hash;
}

ElfW(Dyn)* dynamic_entry(ElfW(Dyn)* dynamic, ElfW(Sxword) tag) {
    if (dynamic == nullptr) return nullptr;
    for (; dynamic->d_tag != DT_NULL; ++dynamic) {
        if (dynamic->d_tag == tag) return dynamic;
    }
    return nullptr;
}

bool defined_global_symbol(const ElfW(Sym)& symbol) {
    const auto binding = ELF64_ST_BIND(symbol.st_info);
    return (binding == STB_GLOBAL || binding == STB_WEAK) &&
           symbol.st_shndx != SHN_UNDEF;
}

void* lookup_dynamic_symbol(const dl_phdr_info& info,
                            ElfW(Dyn)* dynamic, const char* name) {
    ElfW(Addr) load_begin = static_cast<ElfW(Addr)>(-1);
    ElfW(Addr) load_end = 0;
    for (ElfW(Half) index = 0; index < info.dlpi_phnum; ++index) {
        const ElfW(Phdr)& header = info.dlpi_phdr[index];
        if (header.p_type != PT_LOAD) continue;
        const ElfW(Addr) begin = info.dlpi_addr + header.p_vaddr;
        const ElfW(Addr) end = begin + header.p_memsz;
        if (begin < load_begin) load_begin = begin;
        if (end > load_end) load_end = end;
    }
    const auto dynamic_pointer = [&](ElfW(Addr) value) -> ElfW(Addr) {
        // Bionic historically leaves these as load-relative virtual
        // addresses, while other loaders expose already-relocated pointers.
        // Accept both forms and avoid adding the load bias twice.
        if (value >= load_begin && value < load_end) return value;
        return info.dlpi_addr + value;
    };

    auto* symbols_entry = dynamic_entry(dynamic, DT_SYMTAB);
    auto* strings_entry = dynamic_entry(dynamic, DT_STRTAB);
    if (!symbols_entry || !strings_entry) return nullptr;
    auto* symbols = reinterpret_cast<ElfW(Sym)*>(
        dynamic_pointer(symbols_entry->d_un.d_ptr));
    auto* strings = reinterpret_cast<const char*>(
        dynamic_pointer(strings_entry->d_un.d_ptr));

    if (auto* hash_entry = dynamic_entry(dynamic, DT_GNU_HASH)) {
        auto* header = reinterpret_cast<std::uint32_t*>(
            dynamic_pointer(hash_entry->d_un.d_ptr));
        const std::uint32_t bucket_count = header[0];
        const std::uint32_t symbol_offset = header[1];
        std::uint32_t mask_words = header[2];
        const std::uint32_t shift = header[3];
        if (bucket_count == 0 || mask_words == 0) return nullptr;
        auto* bloom = reinterpret_cast<ElfW(Addr)*>(header + 4);
        auto* buckets = reinterpret_cast<std::uint32_t*>(bloom + mask_words);
        auto* chains = buckets + bucket_count;
        const std::uint32_t hash = gnu_hash(name);
        const std::uint32_t bit_count = sizeof(ElfW(Addr)) * 8U;
        const ElfW(Addr) word =
            bloom[(hash / bit_count) & (mask_words - 1U)];
        if (((word >> (hash % bit_count)) &
             (word >> ((hash >> shift) % bit_count)) & 1U) == 0) {
            return nullptr;
        }
        std::uint32_t index = buckets[hash % bucket_count];
        if (index < symbol_offset) return nullptr;
        while (true) {
            const ElfW(Sym)& symbol = symbols[index];
            const std::uint32_t chain = chains[index - symbol_offset];
            if (((chain ^ hash) >> 1U) == 0 &&
                defined_global_symbol(symbol) &&
                std::strcmp(strings + symbol.st_name, name) == 0) {
                return reinterpret_cast<void*>(info.dlpi_addr +
                                               symbol.st_value);
            }
            if ((chain & 1U) != 0) break;
            ++index;
        }
    }

    if (auto* hash_entry = dynamic_entry(dynamic, DT_HASH)) {
        auto* header = reinterpret_cast<std::uint32_t*>(
            dynamic_pointer(hash_entry->d_un.d_ptr));
        const std::uint32_t bucket_count = header[0];
        if (bucket_count == 0) return nullptr;
        auto* buckets = header + 2;
        auto* chains = buckets + bucket_count;
        for (std::uint32_t index = buckets[elf_hash(name) % bucket_count];
             index != STN_UNDEF; index = chains[index]) {
            const ElfW(Sym)& symbol = symbols[index];
            if (defined_global_symbol(symbol) &&
                std::strcmp(strings + symbol.st_name, name) == 0) {
                return reinterpret_cast<void*>(info.dlpi_addr +
                                               symbol.st_value);
            }
        }
    }
    return nullptr;
}

struct SymbolSearch {
    const char* name;
    void* address = nullptr;
};

int find_symbol_callback(dl_phdr_info* info, std::size_t, void* opaque) {
    auto& search = *static_cast<SymbolSearch*>(opaque);
    for (ElfW(Half) index = 0; index < info->dlpi_phnum; ++index) {
        const ElfW(Phdr)& header = info->dlpi_phdr[index];
        if (header.p_type != PT_DYNAMIC) continue;
        auto* dynamic = reinterpret_cast<ElfW(Dyn)*>(
            info->dlpi_addr + header.p_vaddr);
        if (void* address =
                lookup_dynamic_symbol(*info, dynamic, search.name)) {
            search.address = address;
            return 1;
        }
    }
    return 0;
}

}  // namespace

DexRuntime::~DexRuntime() {
    if (address_ != nullptr) ::munmap(address_, size_);
}

bool DexRuntime::map(int descriptor, std::int32_t size) {
    if (descriptor < 0 || size <= 0) return false;
    void* mapped = ::mmap(nullptr, static_cast<std::size_t>(size), PROT_READ,
                          MAP_SHARED, descriptor, 0);
    if (mapped == MAP_FAILED) {
        return false;
    }
    if (address_ != nullptr) ::munmap(address_, size_);
    address_ = mapped;
    size_ = static_cast<std::size_t>(size);
    return true;
}

bool DexRuntime::initialize(JNIEnv* env) {
    if (loader_ != nullptr) return true;
    jobject parent = system_class_loader(env);
    if (parent == nullptr) {
        clear_pending_exception(env, "resolve system class loader");
        return false;
    }

    jclass loader_class = nullptr;
    jobject local_loader = nullptr;
    if (android_api_level() >= 26) {
        loader_class = env->FindClass("dalvik/system/InMemoryDexClassLoader");
        if (loader_class != nullptr) {
            const jmethodID constructor = env->GetMethodID(
                loader_class, "<init>",
                "(Ljava/nio/ByteBuffer;Ljava/lang/ClassLoader;)V");
            jobject buffer = !env->ExceptionCheck() && constructor
                ? env->NewDirectByteBuffer(address_, size_)
                : nullptr;
            if (constructor && buffer) {
                local_loader = env->NewObject(loader_class, constructor, buffer,
                                              parent);
            }
            if (buffer) env->DeleteLocalRef(buffer);
        }
    } else {
        ::mkdir("/data/system/storage-isolation", 0700);
        ::mkdir(kInstalledOatDirectory.data(), 0700);
        const int output = ::open(kInstalledDexPath.data(),
                                  O_CREAT | O_WRONLY | O_TRUNC | O_CLOEXEC,
                                  0600);
        if (output >= 0) {
            const bool ok = write_all(output, address_, size_);
            ::close(output);
            if (ok) {
                loader_class = env->FindClass("dalvik/system/DexClassLoader");
                const jmethodID constructor = loader_class
                    ? env->GetMethodID(
                          loader_class, "<init>",
                          "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;"
                          "Ljava/lang/ClassLoader;)V")
                    : nullptr;
                jstring path = !env->ExceptionCheck() && constructor
                    ? env->NewStringUTF(kInstalledDexPath.data())
                    : nullptr;
                jstring optimized = !env->ExceptionCheck() && path
                    ? env->NewStringUTF(kInstalledOatDirectory.data())
                    : nullptr;
                if (constructor && path && optimized) {
                    local_loader = env->NewObject(loader_class, constructor,
                                                  path, optimized, nullptr,
                                                  parent);
                }
                if (optimized) env->DeleteLocalRef(optimized);
                if (path) env->DeleteLocalRef(path);
            }
        }
    }

    if (clear_pending_exception(env, "create DEX class loader") ||
        loader_class == nullptr || local_loader == nullptr) {
        if (loader_class) env->DeleteLocalRef(loader_class);
        env->DeleteLocalRef(parent);
        return false;
    }
    find_class_ = env->GetMethodID(
        loader_class, "findClass", "(Ljava/lang/String;)Ljava/lang/Class;");
    if (find_class_ != nullptr && !env->ExceptionCheck()) {
        loader_ = env->NewGlobalRef(local_loader);
    }
    const bool failed = clear_pending_exception(env,
                                                "resolve DEX class loader");
    env->DeleteLocalRef(local_loader);
    env->DeleteLocalRef(loader_class);
    env->DeleteLocalRef(parent);
    if (failed || find_class_ == nullptr || loader_ == nullptr) {
        if (loader_ != nullptr) env->DeleteGlobalRef(loader_);
        loader_ = nullptr;
        find_class_ = nullptr;
        return false;
    }
    return true;
}

jclass DexRuntime::find_class(JNIEnv* env, const char* class_name) {
    if (class_name == nullptr || !initialize(env)) return nullptr;
    jstring name = env->NewStringUTF(class_name);
    auto result = name && !env->ExceptionCheck()
        ? static_cast<jclass>(
              env->CallObjectMethod(loader_, find_class_, name))
        : nullptr;
    if (name) env->DeleteLocalRef(name);
    if (clear_pending_exception(env, "find DEX class")) return nullptr;
    return result;
}

bool DexRuntime::invoke(JNIEnv* env, const char* class_name,
                        const std::vector<std::string>& arguments) {
    jclass target = find_class(env, class_name);
    if (target == nullptr) return false;
    const jmethodID main = env->GetStaticMethodID(
        target, "main", "([Ljava/lang/String;)V");
    jclass string_class = !env->ExceptionCheck()
        ? env->FindClass("java/lang/String")
        : nullptr;
    jobjectArray array = string_class && !env->ExceptionCheck()
        ? env->NewObjectArray(static_cast<jsize>(arguments.size()),
                              string_class, nullptr)
        : nullptr;
    if (main == nullptr || array == nullptr) {
        clear_pending_exception(env, "resolve Java main");
        if (array) env->DeleteLocalRef(array);
        if (string_class) env->DeleteLocalRef(string_class);
        env->DeleteLocalRef(target);
        return false;
    }
    for (std::size_t index = 0; index < arguments.size(); ++index) {
        jstring value = env->NewStringUTF(arguments[index].c_str());
        if (value && !env->ExceptionCheck()) {
            env->SetObjectArrayElement(array, static_cast<jsize>(index),
                                       value);
        }
        if (value) env->DeleteLocalRef(value);
        if (env->ExceptionCheck()) break;
    }
    if (!env->ExceptionCheck()) {
        env->CallStaticVoidMethod(target, main, array);
    }
    const bool failed = clear_pending_exception(env, "invoke Java main");
    env->DeleteLocalRef(array);
    env->DeleteLocalRef(string_class);
    env->DeleteLocalRef(target);
    return !failed;
}

int android_api_level() {
    static int api_level = 0;
    if (api_level != 0) return api_level;
    char value[PROP_VALUE_MAX + 1]{};
    if (__system_property_get("ro.build.version.sdk", value) > 0) {
        api_level = std::atoi(value);
    }
    return api_level;
}

bool clear_pending_exception(JNIEnv* env,
                             [[maybe_unused]] const char* operation) {
    if (!env->ExceptionCheck()) return false;
    SI_LOGE("%s failed with Java exception", operation);
    env->ExceptionDescribe();
    env->ExceptionClear();
    return true;
}

void* find_loaded_symbol(const char* name) {
    if (name == nullptr || *name == '\0') return nullptr;
    if (void* address = ::dlsym(RTLD_DEFAULT, name); address != nullptr) {
        return address;
    }
    SymbolSearch search{name};
    ::dl_iterate_phdr(find_symbol_callback, &search);
    return search.address;
}

}  // namespace storage_isolation::android_runtime
