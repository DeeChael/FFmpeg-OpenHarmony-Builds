#!/bin/bash
set -e
source "$(dirname "$0")/../env.sh"
source "$(dirname "$0")/../utils.sh"

print_status "Building libopus"

download_source "https://archive.mozilla.org/pub/opus/opus-1.5.2.tar.gz" "libopus"

build_autoconf "libopus" "--disable-extra-programs"

print_status "libopus built successfully"
