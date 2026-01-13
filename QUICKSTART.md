# Quick Start Guide

## First Time Setup (This PC)

Your dotfiles are already set up! Now let's prepare them for Git:

### 1. Review the Configuration

```bash
cd ~/dotfiles
ls -la
```

### 2. Initialize Git (if not already done)

```bash
cd ~/dotfiles
git add .
git commit -m "Initial commit: Add personal dotfiles"
```

### 3. Push to GitHub

Create a new repository on GitHub, then:

```bash
git remote add origin https://github.com/YOUR_USERNAME/dotfiles.git
git branch -M main
git push -u origin main
```

## Setting Up on a New Machine

### 1. Install Dependencies

**Fedora/RHEL:**
```bash
sudo dnf install -y hyprland waybar grim slurp rofi networkmanager git
```

**Arch Linux:**
```bash
sudo pacman -S hyprland waybar grim slurp rofi networkmanager git
```

**Ubuntu/Debian:**
```bash
sudo apt install -y hyprland waybar grim slurp rofi network-manager git
```

### 2. Clone Your Dotfiles

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### 3. Run Installation

**Install everything:**
```bash
./install.sh
```

**Or install selectively:**
```bash
./install.sh --hypr        # Hyprland only
./install.sh --waybar      # Waybar only
./install.sh --antigravity # Antigravity only
./install.sh --shell       # Shell config only
```

### 4. Install Antigravity Extensions

After installing Antigravity:
```bash
cd ~/dotfiles/antigravity
./install-extensions.sh
```

### 5. Reload Everything

```bash
# Reload Hyprland
hyprctl reload

# Restart Waybar
killall waybar && waybar &

# Reload shell
source ~/.bashrc
```

## Daily Workflow

### Making Changes

All config files are symlinked, so just edit them in the dotfiles directory:

```bash
cd ~/dotfiles
# Edit any config file
vim hypr/hyprland.conf
# Changes are applied immediately via symlink!
```

### Saving Changes

```bash
cd ~/dotfiles
git add .
git commit -m "Update Hyprland keybindings"
git push
```

### Pulling Changes on Another Machine

```bash
cd ~/dotfiles
git pull
# Changes are applied immediately via symlink!
```

## Useful Commands

### Check What's Linked

```bash
ls -la ~/.config/hypr/hyprland.conf
ls -la ~/.config/waybar/config
ls -la ~/.config/Antigravity/User/settings.json
```

### Restore from Backup

```bash
# Find your backup
ls -la ~/.dotfiles_backup_*

# Restore if needed
cp -r ~/.dotfiles_backup_TIMESTAMP/* ~/
```

### Re-run Installation

```bash
cd ~/dotfiles
./install.sh --all
```

## Tips

1. **Backups are automatic**: Every time you run `install.sh`, your existing configs are backed up
2. **Symlinks are magic**: Changes to files in `~/dotfiles` are immediately reflected in your system
3. **Git is your friend**: Commit often, push regularly
4. **Test before pushing**: Make sure your changes work before pushing to avoid breaking other machines
5. **Document custom changes**: Update README.md when you add new features

## Troubleshooting

**Problem: Symlinks broken after moving dotfiles directory**
```bash
cd ~/dotfiles  # Make sure you're in the right place
./install.sh --all  # Re-create symlinks
```

**Problem: Config not applying**
```bash
# Check if symlink exists
ls -la ~/.config/hypr/hyprland.conf

# Re-run setup for specific component
cd ~/dotfiles
./scripts/setup-hypr.sh
```

**Problem: Git conflicts**
```bash
cd ~/dotfiles
git stash          # Save your changes
git pull           # Get remote changes
git stash pop      # Re-apply your changes
# Resolve conflicts manually
```

## Next Steps

- ⭐ Star your own repository so you can find it easily
- 📝 Customize configurations to your liking
- 🔄 Set up automatic sync (optional)
- 🎨 Add more applications to your dotfiles (tmux, vim, etc.)

Happy configuring! 🚀
