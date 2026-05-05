#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libogg"

download_source "https://downloads.xiph.org/releases/ogg/libogg-1.3.5.tar.gz" "libogg"

build_autoconf "libogg"

print_status "libogg built successfully"
