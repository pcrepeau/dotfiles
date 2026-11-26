#!/bin/sh
# Idle/sleep management for sway. Safe to re-run on reload (exec_always).
LOCK='pgrep -x swaylock >/dev/null || swaylock -f -i ~/.config/sway/images/Nord.png'

pkill -x swayidle
while pgrep -x swayidle >/dev/null; do sleep 0.1; done

exec swayidle -w \
    timeout 300  "$LOCK" \
    timeout 600  'swaymsg "output * power off"' \
         resume  'swaymsg "output * power on"' \
    timeout 7200 'systemctl suspend' \
    before-sleep "$LOCK" \
    after-resume 'swaymsg "output * power on"'
