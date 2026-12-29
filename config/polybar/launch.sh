#!/usr/bin/env bash
# Finds this machine's battery, charger, backlight and screens, then starts one bar per screen.
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/a-786-polybar.lock"
flock 9
pkill -u "$UID" -x polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.1; done

right="pulseaudio network"
for p in /sys/class/power_supply/*; do
    [[ -r $p/type ]] || continue
    case $(<"$p/type") in
        Battery) [[ $(cat "$p/scope" 2>/dev/null) == Device ]] || export A786_BATTERY=${p##*/} ;;
        Mains) export A786_ADAPTER=${p##*/} ;;
    esac
done
[[ -n ${A786_BATTERY:-} ]] && right+=" battery"
export A786_RIGHT="$right tray power"

primary=$(xrandr --query | awk '/ connected primary/ {print $1}')
[[ -n $primary ]] || primary=$(xrandr --query | awk '/ connected/ {print $1; exit}')
for m in $(xrandr --query | awk '/ connected/ {print $1}'); do
    tray=""; [[ $m == "$primary" ]] && tray=right
    MONITOR=$m A786_TRAY=$tray polybar main -c "$HOME/.config/polybar/config.ini" 9>&- >/dev/null 2>&1 &
done
