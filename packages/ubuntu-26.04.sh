#!/bin/bash

set -Eeuo pipefail

PACKAGES=(
    # Base
    curl
    wget
    git
    unzip
    zip
    ca-certificates
    software-properties-common
    apt-transport-https

    # Build tools
    build-essential
    cmake
    meson
    ninja-build
    pkg-config

    # Hyprland
    hyprland
    hyprlock
    hypridle
    hyprpaper
    xdg-desktop-portal-hyprland

    # Terminal
    kitty
    fish
    tmux

    # Editor
    neovim

    # CLI
    ripgrep
    fd-find
    fzf
    zoxide
    bat
    eza
    fastfetch

    # Desktop
    waybar
    walker
    wl-clipboard
    grim
    slurp
    swappy
    brightnessctl
    playerctl
    pavucontrol
    network-manager
    blueman

    # Fonts
    fontconfig

    # Misc
    jq
    tree
    btop
)
