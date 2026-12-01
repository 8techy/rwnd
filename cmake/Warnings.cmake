# Warning flags for rwnd's own targets only. Link with:
#   target_link_libraries(<target> PRIVATE rwnd::warnings)
# Third-party (FetchContent) and generated (protobuf) code must not link this:
# -Werror on code we don't control turns its warnings into our build failures.
add_library(rwnd_warnings INTERFACE)
add_library(rwnd::warnings ALIAS rwnd_warnings)
target_compile_options(rwnd_warnings INTERFACE -Wall -Wextra -Wpedantic -Werror)
