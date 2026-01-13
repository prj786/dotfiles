#!/bin/bash

# Dotfiles Installation Script
# Author: scubba
# Description: Automated setup for Hyprland, Waybar, Antigravity, and shell configurations

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get the directory where this script is located
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Create backup directory
create_backup_dir() {
    log_info "Creating backup directory at $BACKUP_DIR"
    mkdir -p "$BACKUP_DIR"
}

# Backup existing config
backup_config() {
    local source=$1
    local name=$2

    if [ -e "$source" ]; then
        log_warning "Backing up existing $name to $BACKUP_DIR"
        cp -r "$source" "$BACKUP_DIR/"
    fi
}

# Create symlink
create_symlink() {
    local source=$1
    local target=$2
    local name=$3

    if [ -e "$target" ] || [ -L "$target" ]; then
        backup_config "$target" "$name"
        rm -rf "$target"
    fi

    mkdir -p "$(dirname "$target")"
    ln -sf "$source" "$target"
    log_success "Linked $name"
}

# Display banner
echo -e "${BLUE}"
echo "╔════════════════════════════════════════╗"
echo "║   Dotfiles Installation Script         ║"
echo "║   Setting up your environment...       ║"
echo "╚════════════════════════════════════════╝"
echo -e "${NC}"

# Parse command line arguments
INSTALL_ALL=true
INSTALL_HYPR=false
INSTALL_WAYBAR=false
INSTALL_ANTIGRAVITY=false
INSTALL_SHELL=false

if [ $# -gt 0 ]; then
    INSTALL_ALL=false
    while [ $# -gt 0 ]; do
        case $1 in
            --hypr)
                INSTALL_HYPR=true
                ;;
            --waybar)
                INSTALL_WAYBAR=true
                ;;
            --antigravity)
                INSTALL_ANTIGRAVITY=true
                ;;
            --shell)
                INSTALL_SHELL=true
                ;;
            --all)
                INSTALL_ALL=true
                ;;
            --help)
                echo "Usage: ./install.sh [OPTIONS]"
                echo ""
                echo "Options:"
                echo "  --all            Install all configurations (default)"
                echo "  --hypr           Install Hyprland configuration only"
                echo "  --waybar         Install Waybar configuration only"
                echo "  --antigravity    Install Antigravity configuration only"
                echo "  --shell          Install shell configuration only"
                echo "  --help           Display this help message"
                exit 0
                ;;
            *)
                log_error "Unknown option: $1"
                echo "Use --help for usage information"
                exit 1
                ;;
        esac
        shift
    done
fi

# Create backup directory
create_backup_dir

# Install configurations based on flags
if [ "$INSTALL_ALL" = true ] || [ "$INSTALL_HYPR" = true ]; then
    log_info "Installing Hyprland configuration..."
    bash "$DOTFILES_DIR/scripts/setup-hypr.sh" "$DOTFILES_DIR"
fi

if [ "$INSTALL_ALL" = true ] || [ "$INSTALL_WAYBAR" = true ]; then
    log_info "Installing Waybar configuration..."
    bash "$DOTFILES_DIR/scripts/setup-waybar.sh" "$DOTFILES_DIR"
fi

if [ "$INSTALL_ALL" = true ] || [ "$INSTALL_ANTIGRAVITY" = true ]; then
    log_info "Installing Antigravity configuration..."
    bash "$DOTFILES_DIR/scripts/setup-antigravity.sh" "$DOTFILES_DIR"
fi

if [ "$INSTALL_ALL" = true ] || [ "$INSTALL_SHELL" = true ]; then
    log_info "Installing shell configuration..."
    bash "$DOTFILES_DIR/scripts/setup-shell.sh" "$DOTFILES_DIR"
fi

echo ""
echo -e "${GREEN}╔════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   Installation Complete! 🎉            ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════╝${NC}"
echo ""
log_info "Backup created at: $BACKUP_DIR"
log_info "Please restart your session or reload configurations"
echo ""
echo "Quick reload commands:"
echo "  Hyprland:     hyprctl reload"
echo "  Waybar:       killall waybar && waybar &"
echo "  Shell:        source ~/.bashrc"
