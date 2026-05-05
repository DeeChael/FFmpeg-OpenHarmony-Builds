#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libiconv"

download_source "https://ftp.gnu.org/pub/gnu/libiconv/libiconv-1.17.tar.gz" "libiconv"

cd "/tmp/build/libiconv"

./configure \
    --host=aarch64-linux-ohos \
    --prefix="${PREFIX}" \
    --enable-static \
    --disable-shared \
    --disable-nls

make -j$(nproc) clean 2>/dev/null || true
make -j$(nproc)
make install

print_status "libiconv built successfully"
