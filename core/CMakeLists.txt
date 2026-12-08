# core/ holds the engine from M2 on. In M0 it only has the C++ smoke test.
include(GoogleTest)  # provides gtest_discover_tests

add_executable(core_smoke_test tests/smoke_test.cpp)
target_link_libraries(core_smoke_test PRIVATE
    wal
    rwnd_proto
    GTest::gtest_main  # gtest plus a main() that runs every TEST
    nlohmann_json::nlohmann_json
    spdlog::spdlog
    tomlplusplus::tomlplusplus
    rwnd::warnings)

# Registers each TEST(...) as its own CTest test, e.g. Smoke.CallsCLibrary.
gtest_discover_tests(core_smoke_test)
