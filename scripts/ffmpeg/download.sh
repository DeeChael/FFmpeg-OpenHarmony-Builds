#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"

FFMPEG_REPO="${FFMPEG_REPO:-https://github.com/FFmpeg/FFmpeg.git}"
FFMPEG_REF="${FFMPEG_REF:-master}"

print_status "Cloning FFmpeg (${FFMPEG_REF})"

rm -rf "/tmp/build/ffmpeg"
git clone --filter=blob:none --branch="${FFMPEG_REF}" "${FFMPEG_REPO}" "/tmp/build/ffmpeg"

cd "/tmp/build/ffmpeg"
FFMPEG_VERSION="$(git describe --tags --always 2>/dev/null || echo "${FFMPEG_REF}")"
echo "FFMPEG_VERSION=${FFMPEG_VERSION}" >> $GITHUB_ENV
echo "FFMPEG_VERSION=${FFMPEG_VERSION}"

print_status "FFmpeg ${FFMPEG_VERSION} cloned successfully"
