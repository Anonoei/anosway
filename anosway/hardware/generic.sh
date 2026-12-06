# Generic hardware profile: works anywhere, no machine-specific outputs.
# Copy to <name>.sh and select with `set $hardware <name>` in local/*.sh.
# Per-machine ideas (see `man 5 sway-output`, `swaymsg -t get_outputs`):
#   output eDP-1 position 0 0 mode 1920x1080@60Hz
#   workspace 1 output HDMI-A-1 eDP-1     ;# pin workspaces to displays
#   (WSGRID_COLS/WSGRID_ROWS env change the workspace grid size)

output * {
    scale 1
    background #000000 solid_color
}

input type:touchpad {
    dwt enabled
    natural_scroll enabled
    tap enabled
    click_method clickfinger
}

input type:keyboard {
    repeat_delay 250
    repeat_rate 40
    xkb_layout us
}
