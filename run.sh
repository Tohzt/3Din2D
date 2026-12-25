#!/usr/bin/env bash
# Serves 3Din2D on localhost (webcam access needs localhost or https).
# Uses PORT if set, otherwise the first free port from 8080 upward.
cd "$(dirname "$0")"
PORT="${PORT:-8080}"
while python3 -c "import socket,sys; s=socket.socket(); sys.exit(0 if s.connect_ex(('127.0.0.1',$PORT))==0 else 1)"; do
  PORT=$((PORT+1))
done
URL="http://localhost:$PORT"
echo "3Din2D running at $URL  (Ctrl+C to stop)"
( sleep 1; xdg-open "$URL" >/dev/null 2>&1 ) &
exec python3 -m http.server "$PORT" --bind 127.0.0.1
