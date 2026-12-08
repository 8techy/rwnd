// M0 smoke test: C++23, the C library, the generated gRPC code and every
// third-party header we depend on all compile together under our warning flags
// and sanitizers.
#include <cstdint>
#include <expected>
#include <string_view>

#include <gtest/gtest.h>
#include <nlohmann/json.hpp>
#include <spdlog/spdlog.h>
#include <toml++/toml.hpp>

#include <rwnd.grpc.pb.h>  // generated from proto/rwnd.proto at build time
#include <wal.h>

namespace {  // anonymous namespace: these names are private to this file

// std::expected<T, E> holds either a T or an E, never both. It is how rwnd
// returns recoverable errors without exceptions (.claude/rules/cpp.md).
std::expected<int, std::string_view> parse_digit(char c) {
    if (c < '0' || c > '9') {
        return std::unexpected("not a digit");  // wraps the value as the error
    }
    return c - '0';
}

}  // namespace

TEST(Smoke, ExpectedHoldsValueOrError) {
    auto ok = parse_digit('7');
    ASSERT_TRUE(ok.has_value());
    EXPECT_EQ(*ok, 7);

    auto bad = parse_digit('x');
    ASSERT_FALSE(bad.has_value());
    EXPECT_EQ(bad.error(), "not a digit");
}

// wal.h wraps its declarations in extern "C", so this links against the plain
// C symbol `wal_version` instead of a C++-mangled name.
TEST(Smoke, CallsCLibrary) { EXPECT_STREQ(wal_version(), "0.0.1"); }

TEST(Smoke, ThirdPartyLibrariesWork) {
    EXPECT_EQ(nlohmann::json::parse(R"({"steps": 3})")["steps"].get<int>(), 3);
    EXPECT_EQ(toml::parse("port = 7398")["port"].value<std::int64_t>(), 7398);
    EXPECT_EQ(spdlog::fmt_lib::format("{}-{}", "rwnd", 1), "rwnd-1");
}

// Proves protoc + the gRPC plugin ran and the generated code links against
// apt's gRPC. The proto package rwnd.v1 becomes the C++ namespace rwnd::v1.
TEST(Smoke, GeneratedGrpcServiceLinks) {
    EXPECT_STREQ(rwnd::v1::Rwnd::service_full_name(), "rwnd.v1.Rwnd");
}
