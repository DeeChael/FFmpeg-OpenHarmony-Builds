#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building FFmpeg"

cd "/tmp/build/ffmpeg"

make -j$(nproc)

print_status "Installing FFmpeg"
make install

print_status "FFmpeg built and installed successfully"
