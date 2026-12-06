#!/usr/bin/env bash
ROOT="${XDG_CONFIG_HOME:-$HOME/.config}/sway"
toolwait="bash ${XDG_CONFIG_HOME:-$HOME/.config}/sway/scripts.d/toolwait.sh"

exec flameshot

swaymsg "workspace number 1"
$toolwait floorp
swaymsg "workspace number 5"
$toolwait code

swaymsg "workspace number 1"
