# Start the ZenOS graphical session on tty1 and retain a recoverable console.
if [[ -z "${DISPLAY:-}" && "$(tty 2>/dev/null)" == "/dev/tty1" ]]; then
  startx
  rc=$?
  printf '\nZenOS graphical session exited (status %s). See ~/.local/state/zenos-desktop.log\n' "$rc"
fi
