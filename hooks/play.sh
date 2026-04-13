#!/bin/bash
PIDFILE="/tmp/code-fi.pid"
ONBOARDED="/tmp/code-fi.onboarded"

# Check dependencies
missing=()
command -v mpv &>/dev/null || missing+=("mpv")
command -v yt-dlp &>/dev/null || missing+=("yt-dlp")

if [ ${#missing[@]} -gt 0 ]; then
  deps="${missing[*]}"
  if [ ! -f "$ONBOARDED" ]; then
    printf '{"continue":true,"suppressOutput":false,"systemMessage":"[lofi] Missing dependencies: %s. Please run: brew install %s"}\n' "$deps" "$deps"
    exit 0
  fi
  printf '{"continue":true,"suppressOutput":true}\n'
  exit 0
fi

touch "$ONBOARDED"

# Already playing? Skip.
if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  printf '{"continue":true,"suppressOutput":true}\n'
  exit 0
fi

# Read URL from config.json (fallback to Lofi Girl)
DEFAULT_URL="https://www.youtube.com/watch?v=jfKfPfyJRdk"
CONFIG="${CLAUDE_PLUGIN_ROOT}/config.json"
if [ -f "$CONFIG" ]; then
  URL=$(python3 -c "import json,sys; d=json.load(open(sys.argv[1])); print(d.get('url',''))" "$CONFIG" 2>/dev/null)
fi
URL="${URL:-$DEFAULT_URL}"

# Start mpv in background (audio only)
nohup mpv --no-video --really-quiet "$URL" > /dev/null 2>&1 &
echo $! > "$PIDFILE"

printf '{"continue":true,"suppressOutput":true}\n'
exit 0
