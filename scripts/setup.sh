#!/bin/bash
set -e
source "$(dirname "$0")/env.sh"

print_status "Creating OHOS cross-compilation toolchain wrappers"

mkdir -p /tmp/ohos-tools

# clang as gcc/g++ wrapper (so --cross-prefix=xxx- works with build systems)
cat > /tmp/ohos-tools/aarch64-linux-ohos-gcc << 'WRAPPER'
#!/bin/sh
exec "<LLVM_DIR>/bin/clang" \
    -target aarch64-linux-ohos \
    --sysroot="<SYSROOT>" \
    -D__MUSL__ \
    "$@"
WRAPPER

cat > /tmp/ohos-tools/aarch64-linux-ohos-g++ << 'WRAPPER'
#!/bin/sh
exec "<LLVM_DIR>/bin/clang++" \
    -target aarch64-linux-ohos \
    --sysroot="<SYSROOT>" \
    -D__MUSL__ \
    "$@"
WRAPPER

cat > /tmp/ohos-tools/aarch64-linux-ohos-cc << 'WRAPPER'
#!/bin/sh
exec "<LLVM_DIR>/bin/clang" \
    -target aarch64-linux-ohos \
    --sysroot="<SYSROOT>" \
    -D__MUSL__ \
    "$@"
WRAPPER

# Symlinks for binutils
ln -sf "${LLVM_DIR}/bin/llvm-ar"      /tmp/ohos-tools/aarch64-linux-ohos-ar
ln -sf "${LLVM_DIR}/bin/llvm-ranlib"  /tmp/ohos-tools/aarch64-linux-ohos-ranlib
ln -sf "${LLVM_DIR}/bin/llvm-nm"      /tmp/ohos-tools/aarch64-linux-ohos-nm
ln -sf "${LLVM_DIR}/bin/llvm-strip"   /tmp/ohos-tools/aarch64-linux-ohos-strip
ln -sf "${LLVM_DIR}/bin/ld.lld"       /tmp/ohos-tools/aarch64-linux-ohos-ld
ln -sf "${LLVM_DIR}/bin/llvm-as"      /tmp/ohos-tools/aarch64-linux-ohos-as
ln -sf "${LLVM_DIR}/bin/llvm-objcopy" /tmp/ohos-tools/aarch64-linux-ohos-objcopy
ln -sf "${LLVM_DIR}/bin/llvm-objdump" /tmp/ohos-tools/aarch64-linux-ohos-objdump

# Fix paths in wrappers
sed -i "s|<LLVM_DIR>|${LLVM_DIR}|g; s|<SYSROOT>|${SYSROOT}|g" \
    /tmp/ohos-tools/aarch64-linux-ohos-gcc \
    /tmp/ohos-tools/aarch64-linux-ohos-g++ \
    /tmp/ohos-tools/aarch64-linux-ohos-cc

chmod +x /tmp/ohos-tools/*

# Add to PATH for all subsequent GHA steps
echo "/tmp/ohos-tools" >> $GITHUB_PATH

# Create meson cross-compilation file
cat > /tmp/ohos-tools/ohos-cross.ini << 'CROSS'
[binaries]
c = '<LLVM_DIR>/bin/clang'
cpp = '<LLVM_DIR>/bin/clang++'
ar = '<LLVM_DIR>/bin/llvm-ar'
ranlib = '<LLVM_DIR>/bin/llvm-ranlib'
nm = '<LLVM_DIR>/bin/llvm-nm'
strip = '<LLVM_DIR>/bin/llvm-strip'
ld = '<LLVM_DIR>/bin/ld.lld'
pkgconfig = '/usr/bin/pkg-config'

[built-in options]
c_args = ['--target=aarch64-linux-ohos', '--sysroot=<SYSROOT>', '-D__MUSL__']
c_link_args = ['--target=aarch64-linux-ohos', '--sysroot=<SYSROOT>', '-fuse-ld=lld']
cpp_args = ['--target=aarch64-linux-ohos', '--sysroot=<SYSROOT>', '-D__MUSL__']
cpp_link_args = ['--target=aarch64-linux-ohos', '--sysroot=<SYSROOT>', '-fuse-ld=lld']

[host_machine]
system = 'linux'
cpu_family = 'aarch64'
cpu = 'aarch64'
endian = 'little'
CROSS

sed -i "s|<LLVM_DIR>|${LLVM_DIR}|g; s|<SYSROOT>|${SYSROOT}|g" \
    /tmp/ohos-tools/ohos-cross.ini

print_status "Toolchain wrappers and meson cross file created in /tmp/ohos-tools/"
ls -la /tmp/ohos-tools/
