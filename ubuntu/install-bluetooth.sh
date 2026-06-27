#!/bin/bash

set -Eeuo pipefail

sudo apt install -y \
    bluez \
    blueman

sudo systemctl enable bluetooth
