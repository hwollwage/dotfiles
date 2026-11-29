#!/usr/bin/env bash

if [ -z "$1" ]; then
  echo "   Shutdown"
  echo "   Reboot"
  echo "   Suspend"
  echo "   Logout"
  echo "   Lock"
  exit 0
fi

case "$1" in
*"Shutdown") setsid systemctl poweroff >/dev/null 2>&1 </dev/null & ;;
*"Reboot") setsid systemctl reboot >/dev/null 2>&1 </dev/null & ;;
*"Suspend") setsid systemctl suspend >/dev/null 2>&1 </dev/null & ;;
*"Logout") setsid loginctl terminate-user "$USER" >/dev/null 2>&1 </dev/null & ;;
*"Lock") setsid hyprlock >/dev/null 2>&1 </dev/null & ;;
esac
