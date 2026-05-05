#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building third-party dependencies for OHOS (${ARCH})"

mkdir -p /tmp/build

# Build all deps. GPL deps are only built when ENABLE_GPL_DEPS=true.
DEPS_DIR="$(dirname "$0")"

"${DEPS_DIR}/libz.sh"
"${DEPS_DIR}/libiconv.sh"
"${DEPS_DIR}/libogg.sh"
"${DEPS_DIR}/libopus.sh"
"${DEPS_DIR}/libvorbis.sh"
"${DEPS_DIR}/libtheora.sh"
"${DEPS_DIR}/libmp3lame.sh"
"${DEPS_DIR}/libvpx.sh"
"${DEPS_DIR}/libaom.sh"
"${DEPS_DIR}/libdav1d.sh"
"${DEPS_DIR}/libfreetype.sh"
"${DEPS_DIR}/libwebp.sh"
"${DEPS_DIR}/openssl.sh"
"${DEPS_DIR}/libsrt.sh"
"${DEPS_DIR}/zimg.sh"
"${DEPS_DIR}/soxr.sh"

if [ "${ENABLE_GPL_DEPS}" = "true" ]; then
    "${DEPS_DIR}/libx264.sh"
    "${DEPS_DIR}/libx265.sh"
fi

print_status "All dependencies built successfully"
ls -la "${PREFIX}/lib/"*.a 2>/dev/null || true
