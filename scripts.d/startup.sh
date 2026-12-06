#!/usr/bin/env bash
# Launch apps on login. Reads a list (first existing wins):
#   $XDG_CONFIG_HOME/sway/local/startup.list   (machine-local, git-ignored)
#   $XDG_CONFIG_HOME/sway/startup.list         (shared)
# Line format:  <workspace|-> <command...>     ('#' comments, blanks ignored)
#   <workspace>  wait for the app's window to open on that workspace number
#   -            just start it in the background (tray apps, daemons)
ROOT="${XDG_CONFIG_HOME:-$HOME/.config}/sway"
toolwait="bash $ROOT/scripts.d/toolwait.sh"

list=
for f in "$ROOT/local/startup.list" "$ROOT/startup.list"; do
    [[ -f $f ]] && { list=$f; break; }
done
[[ -n $list ]] || exit 0

while read -r ws cmd; do
    [[ -z $ws || $ws == \#* || -z $cmd ]] && continue
    if [[ $ws == - ]]; then
        setsid bash -c "$cmd" >/dev/null 2>&1 &
    else
        swaymsg "workspace number $ws" >/dev/null
        $toolwait "$cmd"
    fi
done < "$list"

# Return to the first workspace
swaymsg "workspace number 1" >/dev/null
