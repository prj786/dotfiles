# Dotfiles

Personal configuration files for Hyprland, Waybar, Antigravity (VS Code), and shell environment.

## 📦 What's Included

- **Hyprland**: Window manager configuration with keybindings, appearance settings, and scripts
- **Waybar**: Status bar configuration with custom styling and utility scripts
- **Antigravity**: VS Code-like editor with WebStorm-inspired keybindings and settings
- **Shell**: Bash configuration and profile settings
- **Git**: Git configuration and aliases

## 🚀 Quick Start

### Fresh Installation

1. Clone this repository:
```bash
git clone https://github.com/prj786/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

2. Run the installation script:
```bash
./install.sh
```

This will:
- Backup your existing configurations to `~/.dotfiles_backup_<timestamp>`
- Create symlinks for all configurations
- Set up all necessary directories

### Selective Installation

Install only specific configurations:

```bash
# Install only Hyprland configuration
./install.sh --hypr

# Install only Waybar configuration
./install.sh --waybar

# Install only Antigravity configuration
./install.sh --antigravity

# Install only shell configuration
./install.sh --shell

# Install everything (default)
./install.sh --all
```

## 📂 Repository Structure

```
dotfiles/
├── hypr/                    # Hyprland configuration
│   ├── hyprland.conf        # Main config file
│   ├── hyprpaper.conf       # Wallpaper daemon config
│   ├── pyprland.toml        # PyprLand plugin config
│   └── scripts/             # Utility scripts
│       └── screenshot.sh    # Screenshot tool
│
├── waybar/                  # Waybar configuration
│   ├── config               # Waybar modules config
│   ├── style.css            # Waybar styling
│   └── scripts/             # Utility scripts
│       ├── network-menu.sh  # Network management
│       └── power-menu.sh    # Power options
│
├── antigravity/             # Antigravity (VS Code) configuration
│   ├── settings.json        # Editor settings
│   └── keybindings.json     # Keyboard shortcuts
│
├── assets/                  # Media assets (wallpapers, icons, etc.)
│   └── wallpapers/          # Wallpaper images
│       └── wallpaper.gif    # Default wallpaper
│
├── shell/                   # Shell configuration
│   ├── .bashrc              # Bash configuration
│   └── .profile             # Profile settings
│
├── git/                     # Git configuration
│   └── .gitconfig           # Git settings
│
├── scripts/                 # Installation scripts
│   ├── setup-hypr.sh        # Hyprland setup
│   ├── setup-waybar.sh      # Waybar setup
│   ├── setup-antigravity.sh # Antigravity setup
│   └── setup-shell.sh       # Shell setup
│
├── install.sh               # Main installation script
└── README.md                # This file
```

## 🔧 Configuration Details

### Hyprland

- **Window Management**: Intuitive tiling and floating window controls
- **Keybindings**: Vim-inspired navigation with Super key as modifier
- **Appearance**: Modern blur effects, rounded corners, and smooth animations
- **Scripts**: Screenshot utility and custom launchers

Key bindings:
- `Super + Enter`: Launch terminal
- `Super + Q`: Close window
- `Super + M`: Exit Hyprland
- `Super + [h/j/k/l]`: Navigate windows (Vim-style)
- `Super + [1-9]`: Switch workspaces
- See `hypr/hyprland.conf` for complete list

### Waybar

- **Modules**: Clock, network, battery, system tray, workspaces
- **Custom Scripts**: Network menu, power menu
- **Styling**: Clean, minimal design matching Hyprland theme

### Antigravity

**Features:**
- WebStorm-like keybindings for familiar workflow
- JetBrains Mono font with ligatures
- Vim mode with custom mappings
- GitLens integration with Gemini 2.0 Flash AI
- Clean UI with hidden tabs, activity bar on top
- Auto-save and format on save

**Key Extensions Suggested:**
- Prettier (esbenp.prettier-vscode)
- GitLens (eamodio.gitlens)
- VSCode Icons (vscode-icons-team.vscode-icons)
- Error Lens (usernamehw.errorlens)
- Vim (vscodevim.vim)
- Atlascode (atlassian.atlascode)
- Azure Repos (ms-vsts.team)

**Notable Keybindings:**
- `Shift Shift`: Quick open (WebStorm-style)
- `Alt + Enter`: Quick fix
- `Ctrl + Alt + L`: Format document
- `Ctrl + D`: Duplicate line
- `Ctrl + Y`: Delete line
- See `antigravity/keybindings.json` for complete list

### Shell

- Bash configuration with useful aliases and functions
- Enhanced prompt and history settings
- Custom environment variables

### Git

- User configuration
- Useful aliases
- Default branch and editor settings

## 🔄 Updating Configurations

### Pull Latest Changes

```bash
cd ~/dotfiles
git pull origin main
./install.sh
```

### Add New Configurations

1. Edit config files in the `dotfiles` directory
2. Commit and push changes:
```bash
cd ~/dotfiles
git add .
git commit -m "Update configuration"
git push origin main
```

Changes will be reflected immediately due to symlinks!

## 🔙 Restoring Backups

If something goes wrong, your original configurations are backed up:

```bash
# Find your backup
ls -la ~/.dotfiles_backup_*

# Restore from backup
cp -r ~/.dotfiles_backup_<timestamp>/.config/hypr ~/.config/
# Repeat for other configs as needed
```

## 📋 Requirements

### Hyprland Dependencies
- `hyprland`: Window manager
- `hyprpaper`: Wallpaper daemon
- `pyprland`: Plugin system (optional)
- `grim`, `slurp`: Screenshot tools

### Waybar Dependencies
- `waybar`: Status bar
- `networkmanager`: Network management
- `rofi` or `wofi`: Application launcher

### Antigravity
- Download and install from the official website

### Shell
- `bash`: Bourne Again Shell

## 🛠️ Customization

### Modifying Hyprland

Edit `hypr/hyprland.conf` and reload:
```bash
hyprctl reload
```

### Modifying Waybar

Edit `waybar/config` or `waybar/style.css` and reload:
```bash
killall waybar && waybar &
```

### Modifying Antigravity

Edit `antigravity/settings.json` or `antigravity/keybindings.json` and restart Antigravity.

### Modifying Shell

Edit `shell/.bashrc` and reload:
```bash
source ~/.bashrc
```

### Changing Wallpaper

To use a custom wallpaper:

1. Copy your image to `assets/wallpapers/`:
```bash
cp /path/to/your/image.png ~/dotfiles/assets/wallpapers/wallpaper.png
```

2. Update `hypr/hyprpaper.conf` to reference your new wallpaper:
```bash
preload = ~/.config/hypr/assets/wallpapers/wallpaper.png
wallpaper = ,~/.config/hypr/assets/wallpapers/wallpaper.png
```

3. Reload hyprpaper:
```bash
killall hyprpaper && hyprpaper &
```

**Note**: You can add multiple wallpapers to the `assets/wallpapers/` directory and reference them in your config.

## 📝 Notes

- All configurations use **symlinks**, so changes in the dotfiles directory are reflected immediately
- Backups are created automatically before installation
- Scripts are idempotent - safe to run multiple times
- Configuration files maintain compatibility with latest versions

## 🐛 Troubleshooting

### Symlinks Not Working

If symlinks appear broken, ensure the dotfiles directory hasn't moved:
```bash
cd ~/dotfiles
./install.sh --all
```

### Hyprland Not Starting

Check the log file:
```bash
cat /tmp/hypr/$(ls -t /tmp/hypr | head -n 1)/hyprland.log
```

### Waybar Not Displaying

Ensure dependencies are installed and check for errors:
```bash
waybar -l debug
```

### Antigravity Settings Not Applied

Verify the config directory exists and restart Antigravity:
```bash
ls -la ~/.config/Antigravity/User/
```

## 📄 License

Feel free to use and modify these configurations for your own setup.

## 🤝 Contributing

This is a personal dotfiles repository, but suggestions are welcome!

---

**Enjoy your configured environment! 🎉**
