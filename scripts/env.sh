#!/bin/bash
set -e

export TARGET=aarch64-linux-ohos
export ARCH=arm64-v8a
export OHOS_SDK_NATIVE="${OHOS_SDK_NATIVE:?OHOS_SDK_NATIVE is not set}"
export LLVM_DIR="${OHOS_SDK_NATIVE}/llvm"
export SYSROOT="${OHOS_SDK_NATIVE}/sysroot"

export PREFIX="/opt/ffmpeg-prefix"
export PKG_CONFIG_PATH="${PREFIX}/lib/pkgconfig"
export PKG_CONFIG_LIBDIR="${PREFIX}/lib/pkgconfig:${SYSROOT}/usr/lib/pkgconfig"

export CC="${LLVM_DIR}/bin/clang"
export CXX="${LLVM_DIR}/bin/clang++"
export AR="${LLVM_DIR}/bin/llvm-ar"
export RANLIB="${LLVM_DIR}/bin/llvm-ranlib"
export NM="${LLVM_DIR}/bin/llvm-nm"
export STRIP="${LLVM_DIR}/bin/llvm-strip"
export LD="${LLVM_DIR}/bin/ld.lld"
export AS="${LLVM_DIR}/bin/llvm-as"

export CFLAGS="--target=${TARGET} --sysroot=${SYSROOT} -D__MUSL__ -fPIC"
export CXXFLAGS="--target=${TARGET} --sysroot=${SYSROOT} -D__MUSL__ -fPIC"
export LDFLAGS="--target=${TARGET} --sysroot=${SYSROOT} -fuse-ld=lld"
export CPPFLAGS="--target=${TARGET} --sysroot=${SYSROOT} -D__MUSL__"

mkdir -p "${PREFIX}"
