#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libvpx"

git_clone "https://chromium.googlesource.com/webm/libvpx" "libvpx" "v1.14.1"

cd "/tmp/build/libvpx"

print_status "Configuring libvpx"
CROSS=aarch64-linux-ohos- \
./configure \
    --target=arm64-linux-gcc \
    --prefix="${PREFIX}" \
    --enable-static \
    --disable-shared \
    --disable-examples \
    --disable-docs \
    --disable-tools \
    --disable-unit-tests \
    --enable-vp8 \
    --enable-vp9 \
    --enable-vp9-highbitdepth \
    --enable-postproc \
    --enable-lib-yuv

make -j$(nproc) clean 2>/dev/null || true
make -j$(nproc)
make install

print_status "libvpx built successfully"
