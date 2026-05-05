#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libx265"

git_clone "https://bitbucket.org/multicoreware/x265_git.git" "x265" "stable"

mkdir -p "/tmp/build/x265/build-ohos"
cd "/tmp/build/x265/build-ohos"

print_status "Configuring x265 (12bit)"
cmake ../source \
    -DCMAKE_TOOLCHAIN_FILE="${OHOS_SDK_NATIVE}/build/cmake/ohos.toolchain.cmake" \
    -DOHOS_ARCH="${ARCH}" \
    -DCMAKE_INSTALL_PREFIX="${PREFIX}" \
    -DCMAKE_BUILD_TYPE=Release \
    -DENABLE_SHARED=OFF \
    -DENABLE_CLI=OFF \
    -DHIGH_BIT_DEPTH=ON \
    -DEXPORT_C_API=OFF \
    -DMAIN12=ON

make -j$(nproc) clean 2>/dev/null || true
make -j$(nproc)

# Build main 8bit+10bit library
print_status "Configuring x265 (main)"
mkdir -p "/tmp/build/x265/build-ohos-main"
cd "/tmp/build/x265/build-ohos-main"

cmake ../source \
    -DCMAKE_TOOLCHAIN_FILE="${OHOS_SDK_NATIVE}/build/cmake/ohos.toolchain.cmake" \
    -DOHOS_ARCH="${ARCH}" \
    -DCMAKE_INSTALL_PREFIX="${PREFIX}" \
    -DCMAKE_BUILD_TYPE=Release \
    -DENABLE_SHARED=OFF \
    -DENABLE_CLI=OFF \
    -DEXTRA_LIB="x265_main12.a" \
    -DEXTRA_LINK_FLAGS="-L/tmp/build/x265/build-ohos" \
    -DLINKED_12BIT=ON

make -j$(nproc)
make install

print_status "libx265 built successfully"
