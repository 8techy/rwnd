# Third-party C++ libraries fetched at configure time (decision D2).
# gRPC, protobuf and libcurl come from apt instead (see docs/design/M0.md).
#
# Each one is a release tarball pinned by SHA-256, so a changed or tampered
# download fails the configure step instead of building silently.
# SYSTEM marks their headers as system headers: our -Werror ignores warnings
# inside them, the same way it ignores warnings inside <vector>.
include(FetchContent)

FetchContent_Declare(googletest
    URL https://github.com/google/googletest/archive/refs/tags/v1.18.0.tar.gz
    URL_HASH SHA256=6e3191c1455468b3fc35a417fb565c1c5071aee1b7e7f85e30cf48a98d37d8b5
    SYSTEM)
FetchContent_Declare(benchmark
    URL https://github.com/google/benchmark/archive/refs/tags/v1.10.0.tar.gz
    URL_HASH SHA256=acc5c7c0fbed855c4aaa2d7c3c36fb82b0c15c28f4e151e3f679c2fc0aa404af
    SYSTEM)
FetchContent_Declare(spdlog
    URL https://github.com/gabime/spdlog/archive/refs/tags/v1.17.0.tar.gz
    URL_HASH SHA256=d8862955c6d74e5846b3f580b1605d2428b11d97a410d86e2fb13e857cd3a744
    SYSTEM)
FetchContent_Declare(nlohmann_json
    URL https://github.com/nlohmann/json/releases/download/v3.12.0/json.tar.xz
    URL_HASH SHA256=42f6e95cad6ec532fd372391373363b62a14af6d771056dbfc86160e6dfff7aa
    SYSTEM)
FetchContent_Declare(tomlplusplus
    URL https://github.com/marzer/tomlplusplus/archive/refs/tags/v3.5.1.tar.gz
    URL_HASH SHA256=4821c769370a6489b6a37814f16f3769eee0f2e733a5c129d5d99e2515a95c2b
    SYSTEM)

# Options read by the dependencies' own CMake files. A plain set() before
# FetchContent_MakeAvailable overrides their option() defaults.
set(INSTALL_GTEST OFF)
set(BENCHMARK_ENABLE_TESTING OFF)  # don't build benchmark's own test suite
set(BENCHMARK_ENABLE_INSTALL OFF)
set(BENCHMARK_ENABLE_WERROR OFF)   # their -Werror would break on compiler upgrades (C2)

FetchContent_MakeAvailable(googletest benchmark spdlog nlohmann_json tomlplusplus)
