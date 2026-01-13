#!/bin/bash

option=$(echo -e "Area\nScreen\nWindow" | rofi -dmenu -p "Screenshot")

case $option in
    "Area")
        grimblast save area ~/Pictures/Screenshots/$(date +'%Y%m%d_%H%M%S').png
        notify-send "Screenshot" "Area saved to ~/Pictures/Screenshots"
        ;;
    "Screen")
        grimblast save screen ~/Pictures/Screenshots/$(date +'%Y%m%d_%H%M%S').png
        notify-send "Screenshot" "Screen saved to ~/Pictures/Screenshots"
        ;;
    "Window")
        grimblast save active ~/Pictures/Screenshots/$(date +'%Y%m%d_%H%M%S').png
        notify-send "Screenshot" "Window saved to ~/Pictures/Screenshots"
        ;;
esac
