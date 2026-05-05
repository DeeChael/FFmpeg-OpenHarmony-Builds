#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libwebp"

download_source "https://storage.googleapis.com/downloads.webmproject.org/releases/webp/libwebp-1.4.0.tar.gz" "libwebp"

build_autoconf "libwebp" \
    "--disable-avx2" \
    "--disable-sse2" \
    "--disable-sse4.1" \
    "--disable-neon" \
    "--enable-libwebpdecoder" \
    "--enable-libwebpdemux" \
    "--enable-libwebpmux"

print_status "libwebp built successfully"
