#!/bin/bash

# Kill any existing wofi instances to prevent multiple menus
pkill wofi

# Power menu options
options="Shutdown\nRestart\nLogout"

# Show menu and get selection at top-right (half size of app search: 600x400 -> 300x200)
selected=$(echo -e "$options" | wofi --dmenu --prompt "Power Menu" --width 300 --height 200 --lines 3 --location top_right --xoffset -10 --yoffset 35 --normal-window)

# Execute based on selection
case $selected in
    "Shutdown")
        systemctl poweroff
        ;;
    "Restart")
        systemctl reboot
        ;;
    "Logout")
        hyprctl dispatch exit
        ;;
esac
