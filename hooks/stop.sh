#!/bin/bash
PIDFILE="/tmp/code-fi.pid"

# Kill by PID file
if [ -f "$PIDFILE" ]; then
  kill "$(cat "$PIDFILE")" 2>/dev/null
  rm -f "$PIDFILE"
fi

# Kill any remaining mpv processes as fallback
pkill -f "mpv.*youtube" 2>/dev/null || true

printf '{"continue":true,"suppressOutput":true}\n'
exit 0
