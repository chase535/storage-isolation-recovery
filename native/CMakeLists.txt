cmake_minimum_required(VERSION 3.16)

project(storage_isolation_native LANGUAGES C CXX)

add_library(storage_isolation_native_core STATIC
    src/main/cpp/arguments.cpp
    src/main/cpp/fd_transport.cpp
    src/main/cpp/paths.cpp
    src/main/cpp/protocol.cpp
)

target_include_directories(storage_isolation_native_core
    PUBLIC src/main/cpp/include
)
target_compile_features(storage_isolation_native_core PUBLIC cxx_std_20)

if(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
    target_compile_options(storage_isolation_native_core PRIVATE
        -Wall -Wextra -Wpedantic -Werror
    )
endif()

if(ANDROID)
    # v29 used xHook 1.2.0 directly. Building its pinned source restores that
    # PLT hook path without depending on optional Zygisk PLT callbacks that may
    # be absent.
    add_library(xhook STATIC
        vendor/xhook/xhook.c
        vendor/xhook/xh_core.c
        vendor/xhook/xh_elf.c
        vendor/xhook/xh_jni.c
        vendor/xhook/xh_log.c
        vendor/xhook/xh_util.c
        vendor/xhook/xh_version.c
    )
    target_include_directories(xhook PUBLIC vendor/xhook)
    target_compile_features(xhook PRIVATE c_std_11)
    target_compile_options(xhook PRIVATE
        -Wall -Wextra -fvisibility=hidden
    )
    target_link_libraries(xhook PRIVATE log)
    set_target_properties(xhook PROPERTIES POSITION_INDEPENDENT_CODE ON)

    add_library(storage-isolation SHARED
        src/main/cpp/android/android_runtime.cpp
        src/main/cpp/android/binder_hook.cpp
        src/main/cpp/android/bridge_client.cpp
        src/main/cpp/android/companion_entry.cpp
        src/main/cpp/android/process_hooks.cpp
        src/main/cpp/android/zygisk_module.cpp
    )
    target_include_directories(storage-isolation PRIVATE
        src/main/cpp/android
        vendor/zygisk
    )
    target_link_libraries(storage-isolation PRIVATE
        storage_isolation_native_core
        xhook
        log
        dl
    )
    target_compile_features(storage-isolation PRIVATE cxx_std_20)
    target_compile_options(storage-isolation PRIVATE
        -Wall -Wextra -Werror=format -fvisibility=hidden
        -fvisibility-inlines-hidden -fno-rtti -ffunction-sections -fdata-sections
    )
    target_link_options(storage-isolation PRIVATE
        -Wl,--gc-sections -Wl,--hash-style=both -Wl,--exclude-libs,ALL
        -Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384
    )
    set_target_properties(storage-isolation PROPERTIES
        OUTPUT_NAME "storage-isolation"
        NO_SONAME TRUE
        LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
    )

    target_compile_options(storage_isolation_native_core PRIVATE
        -fvisibility=hidden -fvisibility-inlines-hidden
    )

    add_executable(starter src/main/cpp/android/starter_main.cpp)
    target_include_directories(starter PRIVATE src/main/cpp/android)
    target_link_libraries(starter PRIVATE storage_isolation_native_core log)
    target_compile_features(starter PRIVATE cxx_std_20)
    target_compile_definitions(starter PRIVATE
        STORAGE_ISOLATION_BUILD_STARTER=1
    )
    target_compile_options(starter PRIVATE
        -Wall -Wextra -Werror=format -ffunction-sections -fdata-sections
    )
    target_link_options(starter PRIVATE
        -Wl,--gc-sections
        -Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384
    )
    set_target_properties(starter PROPERTIES
        OUTPUT_NAME "libstarter.so"
        SUFFIX ""
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
    )

    if(CMAKE_BUILD_TYPE STREQUAL "Release" AND CMAKE_STRIP)
        add_custom_command(TARGET storage-isolation POST_BUILD
            COMMAND "${CMAKE_STRIP}" --strip-unneeded
                    "$<TARGET_FILE:storage-isolation>"
        )
        add_custom_command(TARGET starter POST_BUILD
            COMMAND "${CMAKE_STRIP}" --strip-unneeded
                    "$<TARGET_FILE:starter>"
        )
    endif()

    foreach(android_elf_target storage-isolation starter)
        add_custom_command(TARGET ${android_elf_target} POST_BUILD
            COMMAND "${CMAKE_COMMAND}"
                    "-DREADELF=${CMAKE_READELF}"
                    "-DELF_FILE=$<TARGET_FILE:${android_elf_target}>"
                    "-DMIN_LOAD_ALIGNMENT=16384"
                    -P "${CMAKE_CURRENT_SOURCE_DIR}/src/test/cmake/verify_elf_page_alignment.cmake"
            VERBATIM
        )
    endforeach()
endif()

include(CTest)
if(BUILD_TESTING)
    add_executable(storage_isolation_native_core_test
        src/test/cpp/native_core_test.cpp
    )
    target_link_libraries(storage_isolation_native_core_test
        PRIVATE storage_isolation_native_core
    )
    if(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
        target_compile_options(storage_isolation_native_core_test PRIVATE
            -Wall -Wextra -Wpedantic -Werror -UNDEBUG
        )
    elseif(MSVC)
        target_compile_options(storage_isolation_native_core_test PRIVATE
            /UNDEBUG
        )
    endif()
    add_test(
        NAME storage_isolation_native_core_test
        COMMAND storage_isolation_native_core_test
    )
endif()
