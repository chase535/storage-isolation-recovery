cmake_minimum_required(VERSION 3.4.1)

add_definitions(-DRIRU_MODULE)
add_definitions(-DRIRU_MODULE_API_VERSION=${RIRU_MODULE_API_VERSION})
add_definitions(-DRIRU_MODULE_VERSION=${RIRU_MODULE_VERSION})
add_definitions(-DRIRU_MODULE_VERSION_NAME=${RIRU_MODULE_VERSION_NAME})

message("Build type: ${CMAKE_BUILD_TYPE}")

set(LINKER_FLAGS "-ffixed-x18 -Wl,--hash-style=both")
set(C_FLAGS "-Werror=format -fdata-sections -ffunction-sections -fno-exceptions -fno-rtti -fno-threadsafe-statics")

if(CMAKE_BUILD_TYPE STREQUAL "Release")
    set(C_FLAGS "${C_FLAGS} -O2 -fvisibility=hidden -fvisibility-inlines-hidden")
    set(LINKER_FLAGS "${LINKER_FLAGS} -Wl,-exclude-libs,ALL -Wl,--gc-sections")
else()
	add_definitions(-DDEBUG)
    set(C_FLAGS "${C_FLAGS} -O0")
endif()

set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} ${C_FLAGS}")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${C_FLAGS}")

set(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS} ${LINKER_FLAGS}")
set(CMAKE_MODULE_LINKER_FLAGS "${CMAKE_MODULE_LINKER_FLAGS} ${LINKER_FLAGS}")

find_package(xhook REQUIRED CONFIG)
find_package(riru REQUIRED CONFIG)
find_package(nativehelper REQUIRED CONFIG)

add_library(${MODULE_NAME} SHARED
        main.cpp
		android.cpp
        misc.cpp
		wrap.cpp
		dex_file.cpp
		bridge_service.cpp
		app_process.cpp
        socket.cpp
        system_server.cpp
		hidden_api.cpp
		rirud.cpp
		binder_hook.cpp
		plt.c
		tinynew.cpp)

target_link_libraries(${MODULE_NAME} log xhook::xhook riru::riru nativehelper::nativehelper_header_only)

add_custom_command(TARGET ${MODULE_NAME} POST_BUILD
		COMMAND ${CMAKE_STRIP} --remove-section=.comment "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}/lib${MODULE_NAME}.so")

add_executable(starter
        starter.cpp cgroup.cpp misc.cpp)

target_link_libraries(starter log)

if(CMAKE_BUILD_TYPE STREQUAL "Release")
	add_custom_command(TARGET ${MODULE_NAME} POST_BUILD
			COMMAND ${CMAKE_STRIP} --remove-section=.comment "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}/lib${MODULE_NAME}.so")

	add_custom_command(TARGET starter POST_BUILD
			COMMAND ${CMAKE_STRIP} --remove-section=.comment "starter")
endif()