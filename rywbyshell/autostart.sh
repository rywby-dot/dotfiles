#!/usr/bin/env bash
DIR="$HOME/.config/rywbyshell"

"$DIR/clip-notify.sh" &
"$DIR/wallpapers.sh" &
mako &
keepassxc &
/usr/lib/polkit-kde-authentication-agent-1 &
vibepanel &
kitty -1 --start-as=hidden &
wl-paste --type text --watch tuicl -prmode &
wl-paste --type image --watch tuicl -prmode &
