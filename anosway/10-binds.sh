# Launch stuff

## Start launcher
bindsym $KEY_MOD+Space exec $LAUNCH_MENU
bindsym $KEY_MOD+d exec $LAUNCH_MENU

## Terminal
bindsym $KEY_MOD+Return exec $LAUNCH_TERM
## File Explorer
bindsym $KEY_MOD+e exec $LAUNCH_FILE

## Lock
bindsym $KEY_MOD+l exec $EXEC_LOCK

## Logout
bindsym $KEY_MOD+Shift+l exec swaymsg exit

## Kill focused window
bindsym $KEY_MOD+q kill

## Reload sway configuration
bindsym $KEY_MOD+c reload
bindsym $KEY_MOD+Shift+c reload

## Take screenshot
bindsym Print exec $EXEC_SCREENSHOT

# Toggle control center
bindsym $KEY_MOD+n exec $LAUNCH_CC
