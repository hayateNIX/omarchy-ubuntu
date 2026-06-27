#!/bin/bash

set -Eeuo pipefail

sudo apt install -y \
    pipewire \
    pipewire-pulse \
    pipewire-audio \
    wireplumber \
    pavucontrol
