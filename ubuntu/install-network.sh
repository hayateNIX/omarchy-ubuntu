#!/bin/bash

set -Eeuo pipefail

sudo apt install -y \
    network-manager \
    network-manager-gnome

sudo systemctl enable NetworkManager
