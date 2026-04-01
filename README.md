# anosway
 My sway configuration

## Install
1. Run `$SHELL <(curl -sS https://raw.githubusercontent.com/anonoei/anosway/main/install.sh)`


## Dependencies
```
sudo pacman -Syu sway swaylock swayidle swaybg waybar jq mako xdg-desktop-portal \
xdg-desktop-portal-wlr slurp grim wl-clipboard \
ttf-nerd-fonts-symbols ttf-nerd-fonts-symbols-mono ttf-liberation-mono-nerd
sudo pacman -Syu lxqt-archiver kwallet kwallet-pam alacritty
yay -Syu tofi swaync floorp-bin
```
 - [sway](https://github.com/swaywm/sway)
   - swaylock
   - swayidle
   - swaybg
   - swaync
 - AUR: [tofi](https://github.com/philj56/tofi)
 - AUR: [swaync](https://github.com/ErikReider/SwayNotificationCenter)
 - [xdp desktop portal](https://wiki.archlinux.org/title/XDG_Desktop_Portal)
   - [xdg-desktop-portal-wlr](https://archlinux.org/packages/?name=xdg-desktop-portal-wlr)
   - [xdg-desktop-portal-gtk](https://archlinux.org/packages/?name=xdg-desktop-portal-gtk) - fallback
   - [darkman](https://archlinux.org/packages/?name=darkman) - color theme
   - [kwallet](https://archlinux.org/packages/?name=kwallet) - secret portal
 - [waybar](https://github.com/Alexays/Waybar/) - status bar
 - [swaylock-effects](https://github.com/mortie/swaylock-effects)
 - [slurp](https://github.com/emersion/slurp) - screenshots
   - grim
   - wl-copy
 - jq
 - mako
 - sddm
   - Edit `/usr/share/wayland-sessions/sway.desktop`
     - `Exec=dbus-launch sway`
 - fonts
   - pango, Arch: otf-font-awesome | Artix: ttf-font-awesome
     - ttf-nerd-fonts-symbols ttf-nerd-fonts-symbols-mono ttf-liberation-mono-nerd


### Apps
 - lxqt-archiver
 - Secrets:
   - kwallet
   - kwallet-pam
 - Terminal: alacritty
 - Browser: AUR: floorp
