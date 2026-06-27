#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

OMARCHY_DIR="$PROJECT_DIR/omarchy"
OMARCHY_REPO="https://github.com/basecamp/omarchy.git"

if [ ! -d "$OMARCHY_DIR/.git" ]; then
    echo "[INFO] Cloning Omarchy..."
    git clone --depth=1 "$OMARCHY_REPO" "$OMARCHY_DIR"
else
    echo "[INFO] Updating Omarchy..."
    git -C "$OMARCHY_DIR" pull --ff-only
fi
