#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libsrt"

git_clone "https://github.com/Haivision/srt.git" "libsrt" "v1.5.4"

build_cmake "libsrt" \
    -DENABLE_DEBUG=OFF \
    -DENABLE_HEAVY_LOGGING=OFF \
    -DENABLE_APPS=OFF \
    -DENABLE_ENCRYPTION=ON \
    -DENABLE_UNITTESTS=OFF \
    -DUSE_OPENSSL_PC=ON \
    -DCMAKE_DISABLE_FIND_PACKAGE_OpenSSL=OFF

print_status "libsrt built successfully"
