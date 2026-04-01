#!/usr/bin/env bash
ROOT="$HOME/.config/sway"
toolwait="bash $HOME/.config/sway/scripts.d/toolwait.sh"

swaymsg "workspace number 1"
$toolwait floorp
swaymsg "workspace number 5"
$toolwait code

swaymsg "workspace number 1"
