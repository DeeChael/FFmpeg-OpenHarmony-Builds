#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building soxr"

download_source "https://sourceforge.net/projects/soxr/files/soxr-0.1.3-Source.tar.gz" "soxr"

build_cmake "soxr" \
    -DBUILD_SHARED_LIBS=OFF \
    -DBUILD_TESTS=OFF \
    -DWITH_OPENMP=OFF \
    -DBUILD_EXAMPLES=OFF \
    -DHAVE_WORDS_BIGENDIAN=0

print_status "soxr built successfully"
