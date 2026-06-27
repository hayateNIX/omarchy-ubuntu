#!/bin/bash

set -Eeuo pipefail

log_info() {
    printf "\033[1;34m[INFO]\033[0m %s\n" "$1"
}

log_warn() {
    printf "\033[1;33m[WARN]\033[0m %s\n" "$1"
}

log_error() {
    printf "\033[1;31m[ERROR]\033[0m %s\n" "$1"
}

log_success() {
    printf "\033[1;32m[ OK ]\033[0m %s\n" "$1"
}
