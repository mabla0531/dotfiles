#!/usr/bin/env bash
choice=$(printf '%s\n' "Lock" "Logout" "Suspend" "Reboot" "Shutdown" | walker --dmenu -p "Power")
case "$choice" in
  Lock)     hyprlock ;;
  Logout)   hyprctl dispatch 'hl.dsp.exit()' ;;
  Suspend)  hyprlock && systemctl suspend ;;
  Reboot)   systemctl reboot ;;
  Shutdown) systemctl poweroff ;;
esac
