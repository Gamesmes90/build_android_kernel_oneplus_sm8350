#!/bin/bash

. utils/toolchain_env.sh

export PATH="$HOME/android/toolchain_oneplus_sm8350/build-tools/$BUILD_TOOLS_BIN:$HOME/android/toolchain_oneplus_sm8350/$COMPILER_BUILD/bin/:$HOME/android/toolchain_oneplus_sm8350/payload-dumper-go/:$PATH"

HOST_SYSROOT="${BUILD_TOOLS_PATH}/sysroots/x86_64-unknown-linux-musl"
HOST_LIBS="${BUILD_TOOLS_PATH}/linux_musl-x86/lib64"
HOST_INC="${BUILD_TOOLS_PATH}/linux_musl-x86/include"

export HOSTCXXFLAGS="--target=x86_64-unknown-linux-musl --sysroot=${HOST_SYSROOT} -stdlib=libc++"
export HOSTCFLAGS="--target=x86_64-unknown-linux-musl --sysroot=${HOST_SYSROOT} -I${HOST_INC}"
export HOSTLDFLAGS="--target=x86_64-unknown-linux-musl --sysroot=${HOST_SYSROOT} --rtlib=compiler-rt -unwindlib=libunwind -L${HOST_LIBS} -Wl,-rpath,${HOST_SYSROOT}/lib:${HOST_LIBS} -Wl,--dynamic-linker=${HOST_SYSROOT}/lib/libc_musl.so"
export PKG_CONFIG_LIBDIR=""