#!/usr/bin/env bash
#
# Install i3wm configuration files.
# Creates symlinks from this repo to ~/.config/i3/
#
# Usage: ./install.sh [--copy]
#   --copy  Copy files instead of symlinking (no auto-updates from repo)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
I3_CONFIG_DIR="${HOME}/.config/i3"

USE_COPY=false
if [[ "${1:-}" == "--copy" ]]; then
    USE_COPY=true
fi

install_file() {
    local src="$1"
    local dest="$2"

    if [[ -e "$dest" || -L "$dest" ]]; then
        local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
        echo "  Backing up existing $(basename "$dest") -> $(basename "$backup")"
        mv "$dest" "$backup"
    fi

    if $USE_COPY; then
        cp "$src" "$dest"
        echo "  Copied $(basename "$src") -> $dest"
    else
        ln -s "$src" "$dest"
        echo "  Linked $(basename "$src") -> $dest"
    fi
}

echo "Installing i3 configuration..."
echo "  Source: $SCRIPT_DIR"
echo "  Target: $I3_CONFIG_DIR"
echo ""

mkdir -p "$I3_CONFIG_DIR"
mkdir -p "${HOME}/Pictures/screenshots"

install_file "${SCRIPT_DIR}/config" "${I3_CONFIG_DIR}/config"
install_file "${SCRIPT_DIR}/i3status.conf" "${I3_CONFIG_DIR}/i3status.conf"

echo ""
echo "Done! Reload i3 with \$mod+Shift+r to apply changes."
