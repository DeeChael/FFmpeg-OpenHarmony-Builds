#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building dav1d"

git_clone "https://code.videolan.org/videolan/dav1d.git" "dav1d" "1.4.3"

build_meson "dav1d" \
    -Denable_tools=false \
    -Denable_tests=false

print_status "dav1d built successfully"
