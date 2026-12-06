# Setup
include ~/.config/sway/anosway/hardware/$hardware.sh

## Config
# "yes" lets the cursor steal focus mid-keybind after cross-output moves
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

font pango:$CONF_FONT $CONF_FONT_SIZE

## Lock/Power off
exec swayidle -w \
    timeout $CONF_LOCK_AFTER '$EXEC_LOCK' \
    timeout $CONF_LOCK_OFF 'swaymsg "output * power off"' resume 'swaymsg "output * power on"' \
    before-sleep '$EXEC_LOCK'

## Misc
### Show if app is Xwayland or native
for_window [shell=".*"] title_format "%title :: %shell"
