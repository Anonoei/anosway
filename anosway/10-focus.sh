set $wsgrid exec --no-startup-id ~/.config/sway/scripts.d/wsgrid.sh

# Media keys (work while locked)
    bindsym --locked --no-warn XF86AudioRaiseVolume exec $EXEC_VOL_UP
    bindsym --locked --no-warn XF86AudioLowerVolume exec $EXEC_VOL_DOWN
    bindsym --locked --no-warn XF86AudioMute exec $EXEC_VOL_MUTE
    bindsym --locked --no-warn XF86AudioMicMute exec $EXEC_MIC_MUTE
    bindsym --locked --no-warn XF86MonBrightnessUp exec $EXEC_BRIGHT_UP
    bindsym --locked --no-warn XF86MonBrightnessDown exec $EXEC_BRIGHT_DOWN

# Move focus $KEY_MOD - Change focused window
    bindsym {
        $KEY_MOD+$KEY_U focus up
        $KEY_MOD+$KEY_D focus down
        $KEY_MOD+$KEY_L focus left
        $KEY_MOD+$KEY_R focus right
    }

# Move window $Mod+Alt - Move window in current workspace
    bindsym {
        $KEY_MOD+$KEY_ADJ+$KEY_U move up
        $KEY_MOD+$KEY_ADJ+$KEY_D move down
        $KEY_MOD+$KEY_ADJ+$KEY_L move left
        $KEY_MOD+$KEY_ADJ+$KEY_R move right
    }

# View workspace - $KEY_MOD+ctrl - View different workspace
    bindsym {
        $KEY_MOD+$KEY_VIEW+$KEY_U $wsgrid w u
        $KEY_MOD+$KEY_VIEW+$KEY_D $wsgrid w d
        $KEY_MOD+$KEY_VIEW+$KEY_L $wsgrid w l
        $KEY_MOD+$KEY_VIEW+$KEY_R $wsgrid w r
    }

# Move workspace - $Mod+Shift - Move window to new workspace
    bindsym {
        # One script call = one atomic swaymsg (no move/view race)
        $KEY_MOD+$KEY_MOVE+$KEY_U $wsgrid m u
        $KEY_MOD+$KEY_MOVE+$KEY_D $wsgrid m d
        $KEY_MOD+$KEY_MOVE+$KEY_L $wsgrid m l
        $KEY_MOD+$KEY_MOVE+$KEY_R $wsgrid m r
    }

# Move window to another display - $Mod+Alt+Shift - window follows focus
    bindsym {
        $KEY_MOD+$KEY_OUT_MOVE+$KEY_U move container to output up; focus output up
        $KEY_MOD+$KEY_OUT_MOVE+$KEY_D move container to output down; focus output down
        $KEY_MOD+$KEY_OUT_MOVE+$KEY_L move container to output left; focus output left
        $KEY_MOD+$KEY_OUT_MOVE+$KEY_R move container to output right; focus output right
    }

# Focus another display - $Mod+Alt+Ctrl
    bindsym {
        $KEY_MOD+$KEY_OUT_FOCUS+$KEY_U focus output up
        $KEY_MOD+$KEY_OUT_FOCUS+$KEY_D focus output down
        $KEY_MOD+$KEY_OUT_FOCUS+$KEY_L focus output left
        $KEY_MOD+$KEY_OUT_FOCUS+$KEY_R focus output right
    }

# Switch to workspace
    bindsym $KEY_MOD+1 workspace number 1
    bindsym $KEY_MOD+2 workspace number 2
    bindsym $KEY_MOD+3 workspace number 3
    bindsym $KEY_MOD+4 workspace number 4
    bindsym $KEY_MOD+5 workspace number 5
    bindsym $KEY_MOD+6 workspace number 6
    bindsym $KEY_MOD+7 workspace number 7
    bindsym $KEY_MOD+8 workspace number 8
    bindsym $KEY_MOD+9 workspace number 9
# Move focused container to workspace
    bindsym $KEY_MOD+$KEY_MOVE+1 move container to workspace number 1; workspace number 1
    bindsym $KEY_MOD+$KEY_MOVE+2 move container to workspace number 2; workspace number 2
    bindsym $KEY_MOD+$KEY_MOVE+3 move container to workspace number 3; workspace number 3
    bindsym $KEY_MOD+$KEY_MOVE+4 move container to workspace number 4; workspace number 4
    bindsym $KEY_MOD+$KEY_MOVE+5 move container to workspace number 5; workspace number 5
    bindsym $KEY_MOD+$KEY_MOVE+6 move container to workspace number 6; workspace number 6
    bindsym $KEY_MOD+$KEY_MOVE+7 move container to workspace number 7; workspace number 7
    bindsym $KEY_MOD+$KEY_MOVE+8 move container to workspace number 8; workspace number 8
    bindsym $KEY_MOD+$KEY_MOVE+9 move container to workspace number 9; workspace number 9

#
# Layout stuff:
#
    # You can "split" the current object of your focus with
    # $KEY_MOD+b or $KEY_MOD+v, for horizontal and vertical splits
    # respectively.
    bindsym $KEY_MOD+b splith
    bindsym $KEY_MOD+v splitv

    # Switch the current container between different layout styles
    # bindsym $KEY_MOD+s layout stacking
    # bindsym $KEY_MOD+w layout tabbed
    # bindsym $KEY_MOD+e layout toggle split

    # Make the current focus fullscreen
    bindsym $KEY_MOD+f fullscreen

    # Toggle the current focus between tiling and floating mode
    bindsym $KEY_MOD+Shift+space floating toggle

    # Swap focus between the tiling area and the floating area
    #bindsym $KEY_MOD+space focus mode_toggle

    # Move focus to the parent container
    bindsym $KEY_MOD+a focus parent
#
# Scratchpad:
#
    # Sway has a "scratchpad", which is a bag of holding for windows.
    # You can send windows there and get them back later.

    # Move the currently focused window to the scratchpad
    bindsym $KEY_MOD+Shift+minus move scratchpad

    # Show the next scratchpad window or hide the focused scratchpad window.
    # If there are multiple scratchpad windows, this command cycles through them.
    bindsym $KEY_MOD+minus scratchpad show
#
# Resizing containers:
#
mode "resize" {
    # left will shrink the containers width
    # right will grow the containers width
    # up will shrink the containers height
    # down will grow the containers height
    bindsym $KEY_L resize shrink width 10px
    bindsym $KEY_D resize grow height 10px
    bindsym $KEY_U resize shrink height 10px
    bindsym $KEY_R resize grow width 10px

    # Return to default mode
    bindsym Return mode "default"
    bindsym Escape mode "default"
}
bindsym $KEY_MOD+r mode "resize"
