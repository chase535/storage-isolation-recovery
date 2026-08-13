#include <elf.h>
#include <sys/mman.h>
#include <unistd.h>

#include <algorithm>
#include <cctype>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <set>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

namespace {

template <typename T>
const T* at(const std::vector<std::uint8_t>& file, std::size_t offset,
            std::size_t count = 1) {
    if (offset > file.size() || count > (file.size() - offset) / sizeof(T)) {
        throw std::runtime_error("ELF table is outside the file");
    }
    return reinterpret_cast<const T*>(file.data() + offset);
}

std::size_t page_align(std::size_t value, std::size_t page_size) {
    return (value + page_size - 1) & ~(page_size - 1);
}

bool printable(std::uint8_t value) {
    return value >= 0x20 && value <= 0x7e;
}

}  // namespace

int main(int argc, char** argv) try {
    if (argc != 3 || std::string_view(argv[1]) != "--execute-trusted-elf") {
        std::cerr << "usage: recover_native_strings --execute-trusted-elf "
                     "<verified-x86_64-android-elf>\n"
                     "warning: this executes code selected from the input ELF; "
                     "use the hash-pinned sandbox wrapper\n";
        return 2;
    }

    std::ifstream input(argv[2], std::ios::binary);
    if (!input) {
        throw std::runtime_error("cannot open input ELF");
    }
    std::vector<std::uint8_t> file((std::istreambuf_iterator<char>(input)), {});
    const auto* ehdr = at<Elf64_Ehdr>(file, 0);
    if (std::memcmp(ehdr->e_ident, ELFMAG, SELFMAG) != 0 ||
        ehdr->e_ident[EI_CLASS] != ELFCLASS64 ||
        ehdr->e_ident[EI_DATA] != ELFDATA2LSB ||
        ehdr->e_machine != EM_X86_64) {
        throw std::runtime_error("expected a little-endian x86_64 ELF");
    }

    const auto* phdrs = at<Elf64_Phdr>(file, ehdr->e_phoff, ehdr->e_phnum);
    std::size_t image_size = 0;
    for (std::size_t i = 0; i < ehdr->e_phnum; ++i) {
        if (phdrs[i].p_type == PT_LOAD) {
            image_size = std::max<std::size_t>(
                image_size, phdrs[i].p_vaddr + phdrs[i].p_memsz);
        }
    }
    const auto page_size = static_cast<std::size_t>(::sysconf(_SC_PAGESIZE));
    image_size = page_align(image_size, page_size);
    auto* image = static_cast<std::uint8_t*>(
        ::mmap(nullptr, image_size, PROT_READ | PROT_WRITE | PROT_EXEC,
               MAP_PRIVATE | MAP_ANONYMOUS, -1, 0));
    if (image == MAP_FAILED) {
        throw std::runtime_error("mmap failed");
    }

    for (std::size_t i = 0; i < ehdr->e_phnum; ++i) {
        const auto& phdr = phdrs[i];
        if (phdr.p_type != PT_LOAD) {
            continue;
        }
        if (phdr.p_offset > file.size() ||
            phdr.p_filesz > file.size() - phdr.p_offset ||
            phdr.p_vaddr + phdr.p_memsz > image_size) {
            throw std::runtime_error("invalid PT_LOAD range");
        }
        std::memcpy(image + phdr.p_vaddr, file.data() + phdr.p_offset,
                    phdr.p_filesz);
    }

    const auto* shdrs = at<Elf64_Shdr>(file, ehdr->e_shoff, ehdr->e_shnum);
    if (ehdr->e_shstrndx >= ehdr->e_shnum) {
        throw std::runtime_error("invalid section-name string table");
    }
    const auto& shstr = shdrs[ehdr->e_shstrndx];
    const auto* section_names =
        reinterpret_cast<const char*>(at<std::uint8_t>(file, shstr.sh_offset,
                                                       shstr.sh_size));

    const Elf64_Shdr* init_array = nullptr;
    std::set<Elf64_Addr> decryptors;
    for (std::size_t i = 0; i < ehdr->e_shnum; ++i) {
        const auto& section = shdrs[i];
        const std::string_view name(section_names + section.sh_name);
        if (name == ".init_array") {
            init_array = &section;
        }
        if (section.sh_type != SHT_DYNSYM || section.sh_link >= ehdr->e_shnum) {
            continue;
        }
        const auto& strings = shdrs[section.sh_link];
        const auto* string_table = reinterpret_cast<const char*>(
            at<std::uint8_t>(file, strings.sh_offset, strings.sh_size));
        const auto count = section.sh_size / sizeof(Elf64_Sym);
        const auto* symbols = at<Elf64_Sym>(file, section.sh_offset, count);
        for (std::size_t j = 0; j < count; ++j) {
            const std::string_view symbol_name(string_table + symbols[j].st_name);
            if (symbol_name.starts_with("decrypt.") && symbols[j].st_value != 0) {
                decryptors.insert(symbols[j].st_value);
            }
        }
    }

    // starter is stripped more aggressively: its literal decryptors have no names,
    // but every relative relocation in .init_array names one of them.
    if (decryptors.empty() && init_array != nullptr) {
        for (std::size_t i = 0; i < ehdr->e_shnum; ++i) {
            const auto& section = shdrs[i];
            if (section.sh_type != SHT_RELA) {
                continue;
            }
            const auto count = section.sh_size / sizeof(Elf64_Rela);
            const auto* relas = at<Elf64_Rela>(file, section.sh_offset, count);
            for (std::size_t j = 0; j < count; ++j) {
                const auto& rela = relas[j];
                if (ELF64_R_TYPE(rela.r_info) == R_X86_64_RELATIVE &&
                    rela.r_offset >= init_array->sh_addr &&
                    rela.r_offset < init_array->sh_addr + init_array->sh_size &&
                    rela.r_addend > 0) {
                    decryptors.insert(static_cast<Elf64_Addr>(rela.r_addend));
                }
            }
        }
    }

    if (decryptors.empty()) {
        throw std::runtime_error("no literal decryptors found");
    }
    for (const auto address : decryptors) {
        if (address >= image_size) {
            throw std::runtime_error("decryptor address is outside the image");
        }
        reinterpret_cast<void (*)()>(image + address)();
    }

    std::cout << "# executed " << decryptors.size() << " decryptors\n";
    std::set<std::pair<std::size_t, std::string>> strings;
    for (std::size_t i = 0; i < ehdr->e_phnum; ++i) {
        const auto& phdr = phdrs[i];
        if (phdr.p_type != PT_LOAD || (phdr.p_flags & PF_W) == 0) {
            continue;
        }
        std::size_t cursor = phdr.p_vaddr;
        const std::size_t end = phdr.p_vaddr + phdr.p_memsz;
        while (cursor < end) {
            while (cursor < end && !printable(image[cursor])) {
                ++cursor;
            }
            const auto start = cursor;
            while (cursor < end && printable(image[cursor])) {
                ++cursor;
            }
            if (cursor - start >= 4) {
                strings.emplace(start, std::string(
                                           reinterpret_cast<char*>(image + start),
                                           cursor - start));
            }
        }
    }
    for (const auto& [address, value] : strings) {
        std::cout << "0x" << std::hex << address << std::dec << "  " << value
                  << '\n';
    }

    ::munmap(image, image_size);
    return 0;
} catch (const std::exception& error) {
    std::cerr << "recover_native_strings: " << error.what() << '\n';
    return 1;
}
