# libwal: the C11 write-ahead log.

# STATIC is explicit so the global BUILD_SHARED_LIBS variable can't silently
# turn this into a shared library.
add_library(wal STATIC src/wal.c)

# PUBLIC include/: wal.c and every target that links wal can #include <wal.h>.
# PRIVATE src/: only wal's own sources see internal headers.
target_include_directories(wal
    PUBLIC include
    PRIVATE src)

# PRIVATE: -Werror applies to wal's sources only. PUBLIC would push it onto
# every target that links wal.
target_link_libraries(wal PRIVATE rwnd::warnings)

# Smoke test: a plain C program that links wal and checks wal_version().
add_executable(test_wal_smoke tests/test_smoke.c)
# Linking wal gives the test wal's PUBLIC include dir; the test asks for the
# warnings itself, because it doesn't inherit them from wal.
target_link_libraries(test_wal_smoke PRIVATE wal rwnd::warnings)
add_test(NAME wal_smoke COMMAND test_wal_smoke)
