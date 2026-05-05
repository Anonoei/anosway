# Read `man 5 sway-output` for a complete reference.
# Hardware: Framework 13

## Output
### You can get the names of your outputs by running: swaymsg -t get_outputs
output * {
    scale 1
    scale_filter smart
    background #000000 solid_color
    adaptive_sync on
    render_bit_depth 8
    allow_tearing no
}

output eDP-1 {
    position 0 0
    mode 2256x1504@60Hz
    subpixel none
    color_profile icc /usr/share/color/icc/BOE_CQ_______NE135FBM_N41_03.icm
}

## Input
### You can get the names of your inputs by running: swaymsg -t get_inputs
input type:touchpad {
    dwt enabled
    accel_profile adaptive
    pointer_accel 0
    natural_scroll enabled
    middle_emulation enabled
    click_method clickfinger
    clickfinger_button_map lrm
    scroll_method two_finger
    scroll_factor 0.5
}

input type:keyboard {
    repeat_delay 250
    repeat_rate 40
    xkb_layout us
}
