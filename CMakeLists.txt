cmake_minimum_required(VERSION 3.24)
project(gta_sa C CXX)

if(NOT CMAKE_CONFIGURATION_TYPES AND NOT CMAKE_BUILD_TYPE)
	set(CMAKE_BUILD_TYPE Debug CACHE STRING "" FORCE)
endif()

if(CMAKE_SIZEOF_VOID_P EQUAL 8)
	set(GTA_ARCH x64)
else()
	set(GTA_ARCH x86)
endif()

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/build/binaries/${GTA_ARCH}/$<CONFIG>)
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/build/libraries/${GTA_ARCH}/$<CONFIG>)

if(MSVC)
	set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
	add_compile_options(/MP)
endif()

set(BUILD_SHARED_LIBS OFF CACHE BOOL "" FORCE)
set(BUILD_TESTING OFF CACHE BOOL "" FORCE)

set(GTA_GAME_DIR "" CACHE PATH "the game's folder, the debugger starts there")
set(GTA_DEBUG_ARGS "" CACHE STRING "the debugger's command line")
set_property(DIRECTORY PROPERTY VS_STARTUP_PROJECT gta_sa)

set(THIRDPARTY_DIR ${CMAKE_SOURCE_DIR}/third-party)
set(GTA_SRC_DIR ${CMAKE_SOURCE_DIR}/source)

add_subdirectory(third-party)
add_subdirectory(source)
