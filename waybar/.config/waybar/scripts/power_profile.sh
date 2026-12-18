#!/bin/bash
current=$(powerprofilesctl get)

case $current in
"power-saver")
  powerprofilesctl set balanced
  notify-send -u low "Power Profile" "Mode: Balanced "
  ;;
"balanced")
  powerprofilesctl set performance
  notify-send -u low "Power Profile" "Mode: Performance "
  ;;
*)
  powerprofilesctl set power-saver
  notify-send -u low "Power Profile" "Mode: Power Saver "
  ;;
esac
