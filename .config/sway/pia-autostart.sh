#!/bin/sh
# Connect PIA in the background when the Sway session starts.
# Background mode lets piactl connect without the GUI and keeps the tunnel up if the app is closed.
piactl background enable || exit 1

i=0
while [ "$i" -lt 30 ]; do
  state=$(piactl get connectionstate 2>/dev/null || true)
  case "$state" in
    Connected|Connecting|Reconnecting)
      exit 0
      ;;
  esac
  if piactl connect; then
    exit 0
  fi
  i=$((i + 1))
  sleep 1
done
exit 1
