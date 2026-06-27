#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$PROJECT_DIR/lib/log.sh"
source "$PROJECT_DIR/lib/checks.sh"

log_info "Starting Omarchy on Ubuntu..."

check_not_root
check_ubuntu
check_network
check_sudo

log_info "Fetching Omarchy..."
"$PROJECT_DIR/scripts/fetch-omarchy.sh"

log_info "Applying Ubuntu patches..."
"$PROJECT_DIR/scripts/patch-omarchy.sh"

log_info "Installing applications..."
"$PROJECT_DIR/ubuntu/install-apps.sh"

log_info "Installing GPU drivers..."
"$PROJECT_DIR/ubuntu/install-drivers.sh"

log_info "Installing audio..."
"$PROJECT_DIR/ubuntu/install-audio.sh"

log_info "Installing networking..."
"$PROJECT_DIR/ubuntu/install-network.sh"

log_info "Installing Bluetooth..."
"$PROJECT_DIR/ubuntu/install-bluetooth.sh"

log_info "Installing Wayland..."
"$PROJECT_DIR/ubuntu/install-wayland.sh"

log_info "Installing Hyprland..."
"$PROJECT_DIR/ubuntu/install-hyprland.sh"

log_info "Installing fonts..."
"$PROJECT_DIR/ubuntu/install-fonts.sh"

log_info "Installing themes..."
"$PROJECT_DIR/ubuntu/install-themes.sh"

log_info "Installing SDDM..."
"$PROJECT_DIR/ubuntu/install-sddm.sh"

log_info "Copying configuration..."
"$PROJECT_DIR/scripts/copy-configs.sh"

log_info "Enabling services..."
"$PROJECT_DIR/scripts/enable-services.sh"

log_success "Installation complete!"
