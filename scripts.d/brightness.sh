#!/usr/bin/env bash
# Backlight up/down using whichever tool exists. Usage: brightness.sh <up|down> [step%]
step=${2:-5}
case ${1:-} in up) s=+ ;; down) s=- ;; *) echo "usage: ${0##*/} <up|down> [step]" >&2; exit 2 ;; esac

if command -v brightnessctl >/dev/null; then
    exec brightnessctl -q set "${step}%${s}"
elif command -v light >/dev/null; then
    [[ $s == + ]] && exec light -A "$step" || exec light -U "$step"
elif command -v xbacklight >/dev/null; then
    [[ $s == + ]] && exec xbacklight -inc "$step" || exec xbacklight -dec "$step"
fi
echo "no backlight tool found (install brightnessctl)" >&2
exit 1
