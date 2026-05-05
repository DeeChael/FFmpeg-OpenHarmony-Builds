#!/bin/bash
set -e
source "$(dirname "$0")/env.sh"
source "$(dirname "$0")/utils.sh"

print_status "Packaging FFmpeg for OHOS"

ARTIFACT_NAME="ffmpeg-${FFMPEG_VERSION}-ohos-arm64-v8a-${VARIANT}"
PKG_DIR="/tmp/pkg/${ARTIFACT_NAME}"
mkdir -p "${PKG_DIR}/bin"
mkdir -p "${PKG_DIR}/lib"
mkdir -p "${PKG_DIR}/include"
mkdir -p "${PKG_DIR}/licenses"

# Binaries
cp "${PREFIX}/bin/"* "${PKG_DIR}/bin/" 2>/dev/null || true

# Static libraries (FFmpeg + deps)
find "${PREFIX}/lib" -name "*.a" -exec cp {} "${PKG_DIR}/lib/" \; 2>/dev/null || true

# Header files (for FFmpeg development)
if [ -d "${PREFIX}/include" ]; then
    cp -r "${PREFIX}/include/"* "${PKG_DIR}/include/" 2>/dev/null || true
fi

# License files
LICENSE_SRC="/tmp/build/ffmpeg/${LICENSE_FILE}"
if [ -f "${LICENSE_SRC}" ]; then
    cp "${LICENSE_SRC}" "${PKG_DIR}/licenses/LICENSE.txt"
fi

# Dependency license files
for dep_license in "/tmp/build"/*/LICENSE* "/tmp/build"/*/COPYING*; do
    if [ -f "${dep_license}" ]; then
        dep_name="$(basename "$(dirname "${dep_license}")")"
        cp "${dep_license}" "${PKG_DIR}/licenses/LICENSE_${dep_name}.txt" 2>/dev/null || true
    fi
done

# Create archive
cd /tmp/pkg
tar -cJf "${ARTIFACT_NAME}.tar.xz" "${ARTIFACT_NAME}"

echo "ARTIFACT_PATH=/tmp/pkg/${ARTIFACT_NAME}.tar.xz" >> $GITHUB_ENV
echo "ARTIFACT_NAME=${ARTIFACT_NAME}.tar.xz" >> $GITHUB_ENV

print_status "Package created: ${ARTIFACT_NAME}.tar.xz"
ls -lh "/tmp/pkg/${ARTIFACT_NAME}.tar.xz"
