# No display manager: logging in on tty1 starts niri. Other TTYs stay plain
# shells (a recovery console if the session ever breaks).

# .zshrc runs after this file, so niri would not see ~/.local/bin (midve-hud etc.).
export PATH="$HOME/.local/bin:$PATH"
if [ -z "${WAYLAND_DISPLAY:-}" ] && [ "$(tty)" = /dev/tty1 ]; then
    ~/start_niri.sh
fi
