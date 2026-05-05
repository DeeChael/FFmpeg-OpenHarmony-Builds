#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libx264"

git_clone "https://code.videolan.org/videolan/x264.git" "x264" "stable"

cd "/tmp/build/x264"

print_status "Configuring x264"
./configure \
    --host=aarch64-linux-ohos \
    --cross-prefix=aarch64-linux-ohos- \
    --prefix="${PREFIX}" \
    --enable-static \
    --disable-cli \
    --disable-opencl \
    --disable-avs \
    --disable-swscale \
    --disable-lavf \
    --disable-ffms \
    --disable-gpac \
    --disable-lsmash \
    --extra-cflags="-fPIC" \
    --extra-ldflags="-fuse-ld=lld"

make -j$(nproc) clean 2>/dev/null || true
make -j$(nproc)
make install

print_status "libx264 built successfully"
