#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

SOURCE="$PROJECT_DIR/omarchy/default"

echo "[INFO] Installing Omarchy configuration..."

cp -a "$SOURCE"/. "$HOME"/

echo "[ OK ] Configuration installed."
