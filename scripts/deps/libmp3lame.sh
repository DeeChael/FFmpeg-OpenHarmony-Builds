#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libmp3lame"

download_source "https://sourceforge.net/projects/lame/files/lame/3.100/lame-3.100.tar.gz" "lame"

build_autoconf "lame" "--disable-analyzer-hooks" "--disable-decoder" "--disable-gtktest" "--disable-frontend"

print_status "libmp3lame built successfully"
