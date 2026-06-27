#!/bin/bash

set -Eeuo pipefail

GPU="$(lspci | grep -Ei 'vga|3d|display')"

if echo "$GPU" | grep -qi nvidia; then
    echo "[INFO] NVIDIA detected."

    sudo ubuntu-drivers autoinstall

elif echo "$GPU" | grep -Eqi 'amd|ati'; then
    echo "[INFO] AMD detected."

    sudo apt install -y \
        mesa-vulkan-drivers \
        mesa-utils

elif echo "$GPU" | grep -qi intel; then
    echo "[INFO] Intel detected."

    sudo apt install -y \
        mesa-vulkan-drivers \
        intel-media-va-driver

else
    echo "[WARN] Unknown GPU."
fi
