#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libtheora"

download_source "https://downloads.xiph.org/releases/theora/libtheora-1.1.1.tar.gz" "libtheora"

build_autoconf "libtheora" "--disable-examples" "--disable-sdltest"

print_status "libtheora built successfully"
