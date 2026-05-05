#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libaom"

git_clone "https://aomedia.googlesource.com/aom" "libaom" "v3.9.1"

build_cmake "libaom" \
    -DENABLE_TESTS=OFF \
    -DENABLE_EXAMPLES=OFF \
    -DENABLE_TOOLS=OFF \
    -DCONFIG_AV1_ENCODER=1 \
    -DCONFIG_AV1_DECODER=1 \
    -DAOM_TARGET_CPU=arm64

print_status "libaom built successfully"
