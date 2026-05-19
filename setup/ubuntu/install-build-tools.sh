#!/usr/bin/env bash
# Install build tools for compiling Python, native deps, etc.
# Run once per machine: bash setup/ubuntu/install-build-tools.sh

set -euo pipefail

sudo apt-get update
sudo apt-get install -y \
    build-essential \
    gdb \
    pkg-config \
    libbz2-dev \
    libffi-dev \
    libgdbm-dev \
    libgdbm-compat-dev \
    liblzma-dev \
    libncurses5-dev \
    libreadline-dev \
    libsqlite3-dev \
    libssl-dev \
    libzstd-dev \
    tk-dev \
    usbutils \
    uuid-dev \
    zlib1g-dev

echo "Build tools installed."
