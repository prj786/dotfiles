#!/bin/bash

# Hyprland Setup Script

set -e

DOTFILES_DIR=${1:-"$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"}
CONFIG_DIR="$HOME/.config/hypr"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[HYPR]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[HYPR]${NC} $1"
}

# Create config directory
mkdir -p "$CONFIG_DIR"
mkdir -p "$CONFIG_DIR/scripts"
mkdir -p "$CONFIG_DIR/assets"

# Create symlinks for Hyprland configs
ln -sf "$DOTFILES_DIR/hypr/hyprland.conf" "$CONFIG_DIR/hyprland.conf"
log_success "Linked hyprland.conf"

ln -sf "$DOTFILES_DIR/hypr/hyprpaper.conf" "$CONFIG_DIR/hyprpaper.conf"
log_success "Linked hyprpaper.conf"

ln -sf "$DOTFILES_DIR/hypr/pyprland.toml" "$CONFIG_DIR/pyprland.toml"
log_success "Linked pyprland.toml"

# Link scripts
for script in "$DOTFILES_DIR/hypr/scripts"/*; do
    if [ -f "$script" ]; then
        script_name=$(basename "$script")
        ln -sf "$script" "$CONFIG_DIR/scripts/$script_name"
        chmod +x "$CONFIG_DIR/scripts/$script_name"
        log_success "Linked script: $script_name"
    fi
done

# Link assets folder (wallpapers, etc.)
if [ -d "$DOTFILES_DIR/assets" ]; then
    ln -sf "$DOTFILES_DIR/assets" "$CONFIG_DIR/assets"
    log_success "Linked assets folder (wallpapers, icons, etc.)"
fi

log_info "Hyprland configuration installed successfully!"
log_info "Run 'hyprctl reload' to apply changes"
