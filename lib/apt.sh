#!/bin/bash

set -Eeuo pipefail

package_exists() {
    apt-cache show "$1" >/dev/null 2>&1
}

install_package() {
    local package="$1"

    if package_exists "$package"; then
        sudo apt install -y "$package"
    else
        echo "[WARN] Package '$package' not found. Skipping."
    fi
}
