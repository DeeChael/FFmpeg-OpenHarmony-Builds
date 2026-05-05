#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building zimg"

git_clone "https://github.com/sekrit-twc/zimg.git" "zimg" "release-3.0.5"

cd "/tmp/build/zimg"

print_status "Configuring zimg"
./autogen.sh 2>/dev/null || true

build_autoconf "zimg"

print_status "zimg built successfully"
