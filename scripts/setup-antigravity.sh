#!/bin/bash

# Antigravity Setup Script

set -e

DOTFILES_DIR=${1:-"$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"}
CONFIG_DIR="$HOME/.config/Antigravity/User"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[ANTIGRAVITY]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[ANTIGRAVITY]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[ANTIGRAVITY]${NC} $1"
}

# Check if Antigravity is installed
if ! command -v antigravity &> /dev/null && ! [ -f "$HOME/.antigravity-server/bin/antigravity" ]; then
    log_warning "Antigravity doesn't appear to be installed"
    log_info "Please install Antigravity first, then run this script again"
    log_info "Or configurations will be ready when you install it"
fi

# Create config directory
mkdir -p "$CONFIG_DIR"

# Create symlinks for Antigravity configs
ln -sf "$DOTFILES_DIR/antigravity/settings.json" "$CONFIG_DIR/settings.json"
log_success "Linked settings.json"

ln -sf "$DOTFILES_DIR/antigravity/keybindings.json" "$CONFIG_DIR/keybindings.json"
log_success "Linked keybindings.json"

# Create snippets directory if needed
mkdir -p "$CONFIG_DIR/snippets"

log_info "Antigravity configuration installed successfully!"
log_info "Restart Antigravity to apply changes"

# Optional: Prompt for extensions installation
if [ -f "$DOTFILES_DIR/antigravity/install-extensions.sh" ]; then
    echo ""
    log_info "To install recommended extensions, run:"
    echo "  $DOTFILES_DIR/antigravity/install-extensions.sh"
    echo ""
fi
