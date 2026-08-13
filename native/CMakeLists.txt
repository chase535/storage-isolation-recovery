cmake_minimum_required(VERSION 3.16)

project(storage_isolation_native LANGUAGES CXX)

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

add_library(storage_isolation_android_contract OBJECT
    src/main/cpp/android/companion_entry.cpp
    src/main/cpp/android/zygisk_module_skeleton.cpp
)
target_link_libraries(storage_isolation_android_contract
    PRIVATE storage_isolation_native_core
)
target_compile_features(storage_isolation_android_contract PRIVATE cxx_std_20)

if(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
    target_compile_options(storage_isolation_android_contract PRIVATE
        -Wall -Wextra -Wpedantic -Werror
    )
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
