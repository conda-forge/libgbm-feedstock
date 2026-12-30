#!/bin/bash
set -ex
# No package here ships the backends (dri_gbm.so, nvidia-drm_gbm.so): they come with the graphics driver of the system.
# Look in the environment first, then where Debian and Ubuntu, Fedora and openSUSE, and Arch keep them.
case "${target_platform}" in
  linux-64) multiarch=x86_64-linux-gnu ;;
  linux-aarch64) multiarch=aarch64-linux-gnu ;;
  linux-ppc64le) multiarch=powerpc64le-linux-gnu ;;
  linux-riscv64) multiarch=riscv64-linux-gnu ;;
esac
meson . build  --prefix=${PREFIX} --libdir=lib -Dc_link_args=-ldl \
  -Dgbm-backends-path=${PREFIX}/lib/gbm${multiarch:+:/usr/lib/${multiarch}/gbm}:/usr/lib64/gbm:/usr/lib/gbm
ninja -C build/ install
