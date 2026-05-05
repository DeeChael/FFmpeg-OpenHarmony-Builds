#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libfreetype"

download_source "https://download.savannah.gnu.org/releases/freetype/freetype-2.13.3.tar.gz" "freetype"

build_autoconf "freetype" "--with-harfbuzz=no" "--with-brotli=no" "--with-png=no"

print_status "libfreetype built successfully"
