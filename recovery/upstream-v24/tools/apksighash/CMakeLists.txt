cmake_minimum_required(VERSION 3.13)
project(apksighash)

set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -Wall")
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall")
add_executable(apksighash main.cpp)