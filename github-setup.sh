#!/bin/bash

# GitHub Setup Script for Dotfiles Repository

set -e

echo "🚀 Setting up GitHub repository for dotfiles"
echo ""

# Check if gh is installed
if ! command -v gh &> /dev/null; then
    echo "📦 Installing GitHub CLI..."
    sudo dnf install -y gh
    echo "✅ GitHub CLI installed"
    echo ""
fi

# Authenticate with GitHub
echo "🔐 Authenticating with GitHub..."
echo "This will open a browser window for authentication"
gh auth login

echo ""
echo "📁 Creating GitHub repository..."

# Navigate to dotfiles directory
cd ~/dotfiles

# Create repository on GitHub
gh repo create dotfiles --public --source=. --description="Personal dotfiles for Hyprland, Waybar, Antigravity, and shell configuration" --push

echo ""
echo "✅ Repository created and pushed successfully!"
echo ""
echo "🔗 Your repository: https://github.com/$(gh api user -q .login)/dotfiles"
echo ""
echo "You can now clone it on any machine with:"
echo "git clone https://github.com/$(gh api user -q .login)/dotfiles.git ~/dotfiles"
