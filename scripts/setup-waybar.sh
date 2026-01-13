#!/bin/bash

# Waybar Setup Script

set -e

DOTFILES_DIR=${1:-"$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"}
CONFIG_DIR="$HOME/.config/waybar"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[WAYBAR]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[WAYBAR]${NC} $1"
}

# Create config directory
mkdir -p "$CONFIG_DIR"
mkdir -p "$CONFIG_DIR/scripts"

# Create symlinks for Waybar configs
ln -sf "$DOTFILES_DIR/waybar/config" "$CONFIG_DIR/config"
log_success "Linked config"

ln -sf "$DOTFILES_DIR/waybar/style.css" "$CONFIG_DIR/style.css"
log_success "Linked style.css"

# Link scripts
for script in "$DOTFILES_DIR/waybar/scripts"/*; do
    if [ -f "$script" ]; then
        script_name=$(basename "$script")
        ln -sf "$script" "$CONFIG_DIR/scripts/$script_name"
        chmod +x "$CONFIG_DIR/scripts/$script_name"
        log_success "Linked script: $script_name"
    fi
done

log_info "Waybar configuration installed successfully!"
log_info "Run 'killall waybar && waybar &' to reload"
