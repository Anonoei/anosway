#!/usr/bin/env bash
# Workspace grid navigation, laid out row-major:
#   1 2 3
#   4 5 6
#   7 8 9
# Usage: wsgrid.sh <w|workspace|m|move> <l|r|u|d>
#   w  view the neighbouring workspace
#   m  move the focused container there and follow it (one atomic swaymsg)
# Env: WSGRID_COLS (default 3), WSGRID_ROWS (default 3). Wraps at the edges.
set -u

cols=${WSGRID_COLS:-3}
rows=${WSGRID_ROWS:-3}
action=${1:-}
dir=${2:-}

case $action in
    m|move) action=m ;;
    w|workspace) action=w ;;
    *) echo "usage: ${0##*/} <w|m> <l|r|u|d>" >&2; exit 2 ;;
esac

cur=$(swaymsg -t get_workspaces | jq -r '.[] | select(.focused) | .num')
# Unnumbered workspace (num == -1) or no answer: nothing sensible to do.
[[ $cur =~ ^[0-9]+$ ]] && (( cur >= 1 && cur <= cols * rows )) || exit 0

idx=$(( cur - 1 ))
row=$(( idx / cols ))
col=$(( idx % cols ))

case $dir in
    l|left)  col=$(( (col + cols - 1) % cols )) ;;
    r|right) col=$(( (col + 1) % cols )) ;;
    u|up)    row=$(( (row + rows - 1) % rows )) ;;
    d|down)  row=$(( (row + 1) % rows )) ;;
    *) echo "bad direction: $dir" >&2; exit 2 ;;
esac

target=$(( row * cols + col + 1 ))

case $action in
    m) exec swaymsg "move container to workspace number $target; workspace number $target" ;;
    w) exec swaymsg "workspace number $target" ;;
esac
