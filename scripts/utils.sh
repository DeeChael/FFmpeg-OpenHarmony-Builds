#!/bin/bash
set -e

print_status() {
    echo "================================================"
    echo "  $1"
    echo "================================================"
}

download_source() {
    local url="$1"
    local dir="$2"
    local filename="${url##*/}"

    mkdir -p /tmp/downloads
    if [ ! -f "/tmp/downloads/${filename}" ]; then
        wget -q -O "/tmp/downloads/${filename}" "$url"
    fi

    mkdir -p "/tmp/build/${dir}"
    tar -xf "/tmp/downloads/${filename}" -C "/tmp/build/${dir}" --strip-components=1 2>/dev/null || \
    tar -xzf "/tmp/downloads/${filename}" -C "/tmp/build/${dir}" --strip-components=1 2>/dev/null
}

git_clone() {
    local url="$1"
    local dir="$2"
    local ref="${3:-master}"

    rm -rf "/tmp/build/${dir}"
    git clone --depth 1 --branch "$ref" --filter=blob:none "$url" "/tmp/build/${dir}"
}

build_autoconf() {
    local srcdir="$1"
    shift
    local config_opts=("$@")

    cd "/tmp/build/${srcdir}"
    print_status "Configuring ${srcdir} (autoconf)"
    ./configure \
        --host=aarch64-linux-ohos \
        --prefix="${PREFIX}" \
        --enable-static \
        --disable-shared \
        "${config_opts[@]}"

    print_status "Building ${srcdir}"
    make -j$(nproc) clean 2>/dev/null || true
    make -j$(nproc)
    make install
    print_status "Finished ${srcdir}"
}

build_cmake() {
    local srcdir="$1"
    shift
    local config_opts=("$@")

    mkdir -p "/tmp/build/${srcdir}/build-ohos"
    cd "/tmp/build/${srcdir}/build-ohos"
    print_status "Configuring ${srcdir} (cmake)"

    cmake .. \
        -DCMAKE_TOOLCHAIN_FILE="${OHOS_SDK_NATIVE}/build/cmake/ohos.toolchain.cmake" \
        -DOHOS_ARCH="${ARCH}" \
        -DCMAKE_INSTALL_PREFIX="${PREFIX}" \
        -DCMAKE_BUILD_TYPE=Release \
        -DBUILD_SHARED_LIBS=OFF \
        -DBUILD_TESTING=OFF \
        "${config_opts[@]}"

    print_status "Building ${srcdir}"
    make -j$(nproc)
    make install
    print_status "Finished ${srcdir}"
}

build_meson() {
    local srcdir="$1"
    shift
    local config_opts=("$@")

    cd "/tmp/build/${srcdir}"
    print_status "Configuring ${srcdir} (meson)"

    meson setup build-ohos \
        --prefix="${PREFIX}" \
        --libdir=lib \
        --default-library=static \
        --cross-file=/tmp/ohos-tools/ohos-cross.ini \
        "${config_opts[@]}"

    print_status "Building ${srcdir}"
    ninja -C build-ohos
    ninja -C build-ohos install
    print_status "Finished ${srcdir}"
}
