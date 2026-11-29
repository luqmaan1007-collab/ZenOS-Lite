#!/bin/sh
LOG="$HOME/.local/state/zenos-desktop.log"
mkdir -p "$(dirname "$LOG")"
exec >>"$LOG" 2>&1
echo "===== ZenOS graphical session $(date -Is) ====="
echo "DISPLAY=${DISPLAY:-unset} XDG_VTNR=${XDG_VTNR:-unset}"
echo "--- graphics devices ---"
lspci -nnk 2>/dev/null | grep -A3 -Ei 'VGA|3D|Display' || true
echo "--- Xorg startup ---"
if ! command -v Xorg >/dev/null 2>&1; then
  echo "ERROR: Xorg executable is missing."
  exec xterm -fa Monospace -fs 12 -bg '#10172a' -fg white
fi
echo "--- starting XFCE with D-Bus ---"
dbus-run-session -- startxfce4
status=$?
echo "XFCE exited with status $status at $(date -Is)"
echo "--- recent Xorg errors ---"
grep -E '\(EE\)|Fatal server error|no screens found' "$HOME"/.local/share/xorg/Xorg.*.log /var/log/Xorg.*.log 2>/dev/null | tail -80 || true
echo "A diagnostic terminal is being opened. Full log: $LOG"
exec xterm -fa Monospace -fs 12 -bg '#10172a' -fg white -e sh -c 'echo "ZenOS desktop failed to start."; echo "Log: ~/.local/state/zenos-desktop.log"; echo; tail -100 ~/.local/state/zenos-desktop.log; echo; echo "Press Enter to close."; read _'
