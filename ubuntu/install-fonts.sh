#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

FONT_DIR="$HOME/.local/share/fonts"

mkdir -p "$FONT_DIR"

fc-cache -fv

echo "Fonts installed."
