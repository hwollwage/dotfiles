#!/bin/bash
CONFIG="$HOME/.config/waybar/battery-tooltip.jsonc"
current=$(powerprofilesctl get)

case $current in
"power-saver")
  powerprofilesctl set balanced
  sed -i 's/"tooltip-format": "Profile: [^"]*"/"tooltip-format": "Profile: BALANCED"/' "$CONFIG"
  notify-send -u low "Power Profile" "Mode: BALANCED "
  ;;
"balanced")
  powerprofilesctl set performance
  sed -i 's/"tooltip-format": "Profile: [^"]*"/"tooltip-format": "Profile: PERFORMANCE"/' "$CONFIG"
  notify-send -u low "Power Profile" "Mode: PERFORMANCE "
  ;;
*)
  powerprofilesctl set power-saver
  sed -i 's/"tooltip-format": "Profile: [^"]*"/"tooltip-format": "Profile: POWER SAVER"/' "$CONFIG"
  notify-send -u low "Power Profile" "Mode: POWER SAVER "
  ;;
esac

pkill -SIGUSR2 waybar
