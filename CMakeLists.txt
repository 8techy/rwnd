cmake_minimum_required(VERSION 3.28)
project(rwnd VERSION 0.0.1 LANGUAGES C CXX)

# Language standards for every target. EXTENSIONS OFF gives -std=c11 / -std=c++23
# instead of the GNU dialects, so compiler-specific extensions fail to compile.
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
# We use headers, not C++20 modules. Without this, CMake runs a module scanner
# (clang-scan-deps) on every C++ file, which Clang builds need installed.
set(CMAKE_CXX_SCAN_FOR_MODULES OFF)

# Writes build/<preset>/compile_commands.json for clang-tidy and editors.
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

enable_testing()
include(cmake/Warnings.cmake)
include(cmake/Dependencies.cmake)
include(cmake/Format.cmake)

add_subdirectory(wal)
add_subdirectory(proto)
add_subdirectory(core)
