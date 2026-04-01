#!/bin/bash

ANOSWAY_SRC="https://github.com/Anonoei/anosway"

ANOSWAY_ROOT="${HOME}/.config/sway"

echo "Cloning anosway..."
if [[ -d "${ANOSWAY_ROOT}" ]]; then
    rm -rf "${ANOSWAY_ROOT}"
fi
git clone $ANOSWAY_SRC "${ANOSWAY_ROOT}"

mkdir -p "${HOME}/.config/waybar/"
ln -s "${ANOSWAY_ROOT}/plugins/waybar/config" "${HOME}/.config/waybar/config"
