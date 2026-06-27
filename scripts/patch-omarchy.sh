#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

OMARCHY="$PROJECT_DIR/omarchy"

echo "[INFO] Applying Ubuntu patches..."

find "$PROJECT_DIR/patches" -type f | while read -r file
do
    relative="${file#$PROJECT_DIR/patches/}"

    mkdir -p "$(dirname "$OMARCHY/$relative")"

    cp "$file" "$OMARCHY/$relative"
done

echo "[ OK ] Patches applied."

