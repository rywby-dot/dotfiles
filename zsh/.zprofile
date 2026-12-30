export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
export WALLPAPER1="$HOME/Pictures/the-dark-giant-watcher.jpg"
export WALLPAPER2="$HOME/Pictures/the-dark-giant-watcher.jpg"

if [[ -o interactive && $TTY == /dev/tty1 && -z $WAYLAND_DISPLAY && -z $DISPLAY ]]; then
    exec niri-session
fi
