#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building OpenSSL"

download_source "https://github.com/openssl/openssl/releases/download/openssl-3.3.1/openssl-3.3.1.tar.gz" "openssl"

cd "/tmp/build/openssl"

print_status "Configuring OpenSSL"
./Configure \
    linux-aarch64 \
    no-shared \
    no-tests \
    no-asm \
    --cross-compile-prefix=aarch64-linux-ohos- \
    --prefix="${PREFIX}" \
    --libdir=lib

make -j$(nproc) clean 2>/dev/null || true
make -j$(nproc)
make install_sw

print_status "OpenSSL built successfully"
