#!/bin/bash

set -Eeuo pipefail

sudo apt install -y sddm

sudo systemctl enable sddm
