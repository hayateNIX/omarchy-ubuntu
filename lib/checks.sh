#!/bin/bash

set -Eeuo pipefail

check_not_root() {
    if [[ $EUID -eq 0 ]]; then
        echo "Do not run this installer as root."
        exit 1
    fi
}

check_ubuntu() {
    source /etc/os-release

    if [[ "$ID" != "ubuntu" ]]; then
        echo "This installer only supports Ubuntu."
        exit 1
    fi
}

check_network() {
    ping -c1 1.1.1.1 >/dev/null 2>&1 || {
        echo "No Internet connection."
        exit 1
    }
}

check_sudo() {
    sudo -v
}
