#!/bin/bash

# Kill any existing wofi instances to prevent multiple menus
pkill wofi

# Get available WiFi networks (use cached scan for speed)
wifi_list=$(nmcli -f SSID,SECURITY,SIGNAL device wifi list --rescan no 2>/dev/null | tail -n +2 | awk '{printf "📶 %s (%s) %s%%\n", $1, $2, $3}' | head -n 5)

# Get saved VPN connections
vpn_list=$(nmcli -f NAME,TYPE connection show | grep vpn | awk '{print "🔒 VPN: " $1}')

# Get ethernet connections
ethernet_list=$(nmcli -f NAME,TYPE connection show | grep ethernet | awk '{print "🌐 Ethernet: " $1}')

# Build options menu
options="❌ Disconnect"

if [ -n "$wifi_list" ]; then
    options+="\n$wifi_list"
fi
if [ -n "$vpn_list" ]; then
    options+="\n$vpn_list"
fi
if [ -n "$ethernet_list" ]; then
    options+="\n$ethernet_list"
fi

# Show menu at top-right corner
selected=$(echo -e "$options" | wofi --dmenu --prompt "Network" --width 400 --height 300 --lines 10 --location top_right --xoffset -10 --yoffset 35 --normal-window)

# Handle selection
if [ -n "$selected" ]; then
    if [[ "$selected" == "❌ Disconnect" ]]; then
        # Disconnect active connection
        active_conn=$(nmcli -t -f NAME connection show --active | head -n 1)
        if [ -n "$active_conn" ]; then
            nmcli connection down "$active_conn"
            notify-send "Network" "Disconnected from $active_conn"
        fi
    elif [[ "$selected" =~ "📶" ]]; then
        # Extract SSID from selection (format: 📶 SSID (SECURITY) SIGNAL%)
        ssid=$(echo "$selected" | sed 's/📶 //' | awk '{print $1}')
        # Extract security type
        security=$(echo "$selected" | grep -oP '\(\K[^)]+')
        if [[ "$security" != "--" && "$security" != "" ]]; then
            # Prompt for password
            password=$(echo "" | wofi --dmenu --prompt "Password for $ssid" --password --width 300 --height 100 --location top_right --xoffset -10 --yoffset 35 --normal-window)
            if [ -n "$password" ]; then
                nmcli device wifi connect "$ssid" password "$password" && notify-send "Network" "Connected to $ssid" || notify-send "Network" "Failed to connect to $ssid"
            fi
        else
            nmcli device wifi connect "$ssid" && notify-send "Network" "Connected to $ssid" || notify-send "Network" "Failed to connect to $ssid"
        fi
    elif [[ "$selected" =~ "🔒 VPN:" ]]; then
        # Extract VPN name
        vpn_name=$(echo "$selected" | sed 's/🔒 VPN: //')
        nmcli connection up "$vpn_name" && notify-send "Network" "Connected to VPN: $vpn_name" || notify-send "Network" "Failed to connect to VPN"
    elif [[ "$selected" =~ "🌐 Ethernet:" ]]; then
        # Extract ethernet connection name
        eth_name=$(echo "$selected" | sed 's/🌐 Ethernet: //')
        nmcli connection up "$eth_name" && notify-send "Network" "Connected to $eth_name" || notify-send "Network" "Failed to connect to ethernet"
    fi
fi
