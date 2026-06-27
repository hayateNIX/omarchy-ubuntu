#!/bin/bash

set -Eeuo pipefail

SERVICES=(
    NetworkManager
    bluetooth
)

for service in "${SERVICES[@]}"; do
    if systemctl list-unit-files | grep -q "^${service}.service"; then
        sudo systemctl enable "$service"
    fi
done
