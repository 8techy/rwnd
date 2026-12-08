# format-check: fails if any of our C/C++ files isn't clang-format clean (CI runs this).
# format:       rewrites those files in place.
# Pinned to clang-format 18: other major versions format differently, so a
# file clean under one can fail the check under another.
find_program(CLANG_FORMAT clang-format-18)

if(NOT CLANG_FORMAT)
    message(STATUS "clang-format-18 not found: format and format-check targets disabled")
    return()  # leaves this file, the rest of the configure carries on
endif()

# Only our own source dirs: never build/, _deps/ or generated protobuf code.
# CONFIGURE_DEPENDS re-runs the glob on each build, so new files are picked up.
set(_format_globs)
foreach(dir wal core server cli raft sim bench tests)
    foreach(ext c h cpp hpp)
        list(APPEND _format_globs ${PROJECT_SOURCE_DIR}/${dir}/*.${ext})
    endforeach()
endforeach()
file(GLOB_RECURSE RWND_FORMAT_FILES CONFIGURE_DEPENDS ${_format_globs})

add_custom_target(format-check
    COMMAND ${CLANG_FORMAT} --dry-run --Werror ${RWND_FORMAT_FILES}
    COMMENT "Checking formatting with clang-format 18"
    VERBATIM)
add_custom_target(format
    COMMAND ${CLANG_FORMAT} -i ${RWND_FORMAT_FILES}
    COMMENT "Formatting with clang-format 18"
    VERBATIM)
