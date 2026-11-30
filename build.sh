#!/bin/bash
# Build the Lunix ISO on any Linux computer that has Docker.
# Usage:  sudo ./build.sh
set -euo pipefail
cd "$(dirname "$0")"

docker run --rm --privileged -v "$PWD":/work -w /work debian:trixie bash -c "
  apt-get update &&
  apt-get install -y live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools &&
  chmod +x auto/* config/hooks/normal/*.hook.chroot &&
  lb clean --purge && lb config && lb build"

echo
echo "Done:"
ls -lh ./*.iso
