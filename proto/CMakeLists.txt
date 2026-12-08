# Generated C++ code for proto/rwnd.proto, built as the rwnd_proto library.
# gRPC and protobuf come from apt (D2). gRPC's config also finds Protobuf.
find_package(gRPC CONFIG REQUIRED)

add_library(rwnd_proto STATIC rwnd.proto)

# protoc writes rwnd.pb.{h,cc} (messages) and rwnd.grpc.pb.{h,cc} (services)
# into the build directory at build time, and adds the .cc files to rwnd_proto.
protobuf_generate(TARGET rwnd_proto LANGUAGE cpp)
protobuf_generate(TARGET rwnd_proto LANGUAGE grpc
    GENERATE_EXTENSIONS .grpc.pb.h .grpc.pb.cc
    PLUGIN "protoc-gen-grpc=$<TARGET_FILE:gRPC::grpc_cpp_plugin>")

# SYSTEM: code that includes the generated headers doesn't get -Werror failures
# from protoc's output. rwnd_proto doesn't link rwnd::warnings for the same
# reason (decision C2).
target_include_directories(rwnd_proto SYSTEM PUBLIC ${CMAKE_CURRENT_BINARY_DIR})

# PUBLIC: the generated headers include protobuf and grpc++ headers, so every
# user of rwnd_proto needs them too.
target_link_libraries(rwnd_proto PUBLIC protobuf::libprotobuf gRPC::grpc++)
