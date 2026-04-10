# Setup
include ~/.config/sway/anosway/hardware/$hardware.sh

## Config
focus_follows_mouse yes
focus_on_window_activation smart
titlebar_border_thickness 0
titlebar_padding 10 1
hide_edge_borders smart_no_gaps
smart_borders on
smart_gaps on
mouse_warping output
show_marks yes
tiling_drag enable
title_align left

font pango:"LiterationSans Nerd Font" 9

## Lock/Power off
exec swayidle -w \
    timeout $lock_after '$lock' \
    timeout $off_after 'swaymsg "output * power off"' resume 'swaymsg "output * power on"' \
    before-sleep '$lock'

## Misc
### Show if app is Xwayland or native
for_window [shell=".*"] title_format "%title :: %shell"
