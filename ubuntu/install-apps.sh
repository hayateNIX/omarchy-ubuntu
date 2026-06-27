#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$PROJECT_DIR/lib/log.sh"
source "$PROJECT_DIR/lib/apt.sh"
source "$PROJECT_DIR/packages/ubuntu-26.04.sh"

log_info "Installing Ubuntu packages..."

sudo apt update

for package in "${PACKAGES[@]}"; do
    install_package "$package"
done

sudo apt autoremove -y

log_success "Applications installed."
