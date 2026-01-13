#!/bin/bash

# Shell Configuration Setup Script

set -e

DOTFILES_DIR=${1:-"$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"}

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[SHELL]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SHELL]${NC} $1"
}

# Create symlinks for shell configs
ln -sf "$DOTFILES_DIR/shell/.bashrc" "$HOME/.bashrc"
log_success "Linked .bashrc"

ln -sf "$DOTFILES_DIR/shell/.profile" "$HOME/.profile"
log_success "Linked .profile"

# Create symlink for git config
ln -sf "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
log_success "Linked .gitconfig"

log_info "Shell configuration installed successfully!"
log_info "Run 'source ~/.bashrc' to apply changes"
