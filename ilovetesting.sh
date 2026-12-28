#!/bin/bash

# Safely find the first ISO in ~/files
shopt -s nullglob
isos=("$HOME/files/"*.iso)

if [ ${#isos[@]} -eq 0 ]; then
  echo "No ISO found in $HOME/files/"
  exit 1
fi

qemu-system-x86_64 \
  -enable-kvm \
  -cpu host \
  -m 4G \
  -smp 4 \
  -cdrom "${isos[0]}" \
  -boot d
