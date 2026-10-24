#!/bin/sh

dbus-update-activation-environment \
    WAYLAND_DISPLAY \
    XDG_CURRENT_DESKTOP \
    XDG_SESSION_TYPE \
    DISPLAY \
    XDG_SESSION_DESKTOP

pgrep -x kanshi >/dev/null || kanshi &
pgrep -x dunst >/dev/null || dunst &
pgrep -x wbg >/dev/null || wbg -s ~/.cache/wallpaper &
pgrep -x gammastep >/dev/null || gammastep &
pgrep -x waybar >/dev/null || waybar &
# pgrep -f "$HOME/.config/river/scripts/riverstatus" >/dev/null || \
#     "$HOME/.config/river/scripts/riverstatus" | dam &
pgrep -x rivercarro >/dev/null || \
    rivercarro -no-smart-gaps -main-location left -outer-gaps 4 \
    -inner-gaps 4 -main-ratio 0.5 -per-tag &
pgrep -x swayidle >/dev/null || \
    swayidle -w timeout 600 'wlopm --off \*' resume 'wlopm --on \*' &
