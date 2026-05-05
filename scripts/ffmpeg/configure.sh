#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Configuring FFmpeg for OHOS (variant: ${VARIANT})"

cd "/tmp/build/ffmpeg"

# -lpthread is part of musl, -lm is standard
EXTRA_LIBS="-lm -lpthread"

# System libs provided by OHOS SDK
SYSTEM_LIBS="-lhuks -lnative_media_core -lnative_media"

CONFIG_OPTS=(
    --arch=aarch64
    --target-os=linux
    --enable-cross-compile
    --cc="${CC}"
    --cxx="${CXX}"
    --ar="${AR}"
    --ranlib="${RANLIB}"
    --nm="${NM}"
    --strip="${STRIP}"
    --pkg-config-flags="--static"
    --extra-cflags="--target=${TARGET} --sysroot=${SYSROOT} -D__MUSL__ -I${SYSROOT}/usr/include -I${PREFIX}/include"
    --extra-cxxflags="--target=${TARGET} --sysroot=${SYSROOT} -D__MUSL__"
    --extra-ldflags="--target=${TARGET} --sysroot=${SYSROOT} -fuse-ld=lld -L${PREFIX}/lib"
    --extra-libs="${EXTRA_LIBS}"
    --disable-doc
    --disable-ffplay
    --disable-debug
    --disable-stripping
    --enable-static
    --disable-shared
    --enable-pic
    --enable-runtime-cpudetect
    --enable-hardcoded-tables
    --enable-encoder=all
    --enable-decoder=all
    --enable-demuxer=all
    --enable-muxer=all
    --enable-parser=all
    --enable-bsf=all
    --enable-protocol=all
    --enable-filter=all
    --enable-libvpx
    --enable-libopus
    --enable-libvorbis
    --enable-libtheora
    --enable-libmp3lame
    --enable-libaom
    --enable-libdav1d
    --enable-libfreetype
    --enable-libwebp
    --enable-openssl
    --enable-libsrt
    --enable-libzimg
    --enable-libsoxr
    --enable-libiconv
    --enable-zlib
    --enable-bzlib
    --enable-lzma
    --enable-iconv
    --enable-vulkan
    --enable-libdrm
    --prefix="${PREFIX}"
)

# Add license-specific flags
if [ -n "${FF_CONFIGURE_LICENSE}" ]; then
    IFS=' ' read -r -a LICENSE_FLAGS <<< "${FF_CONFIGURE_LICENSE}"
    CONFIG_OPTS+=("${LICENSE_FLAGS[@]}")
fi

# Add GPL dependencies
if [ "${ENABLE_GPL_DEPS}" = "true" ]; then
    CONFIG_OPTS+=(--enable-libx264 --enable-libx265)
fi

print_status "Running FFmpeg configure"
./configure "${CONFIG_OPTS[@]}"

print_status "FFmpeg configure completed successfully"
