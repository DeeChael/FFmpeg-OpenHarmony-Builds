#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building zlib"

download_source "https://github.com/madler/zlib/releases/download/v1.3.1/zlib-1.3.1.tar.gz" "zlib"

cd "/tmp/build/zlib"

CHOST=aarch64-linux-ohos ./configure \
    --prefix="${PREFIX}" \
    --static

make -j$(nproc) clean 2>/dev/null || true
make -j$(nproc)
make install

print_status "zlib built successfully"
