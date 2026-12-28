#!/bin/sh

OUT_DIR="${EXPORT:-$HOME/files}"
mkarchiso -v -w /tmp/archiso-work -o "$HOME/files" .
