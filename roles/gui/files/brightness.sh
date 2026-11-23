#!/usr/bin/env bash
STEP=0.1
MIN=0.1
MAX=1.0

# Automatically detect the first connected display
DISPLAY_NAME=$(xrandr --query | awk '/ connected/{print $1; exit}')
if [ -z "$DISPLAY_NAME" ]; then
  echo "Error: No connected X11 display found (are you on Wayland?)." >&2
  exit 1
fi

CURRENT=$(xrandr --verbose | awk '/'"$DISPLAY_NAME"' connected/{flag=1; next} flag && /Brightness:/{print $2; exit}')
[ -z "$CURRENT" ] && CURRENT=1.0

case "${1:-}" in
  up)    NEW=$(echo "$CURRENT + $STEP" | bc); (( $(echo "$NEW > $MAX" | bc -l) )) && NEW=$MAX ;;
  down)  NEW=$(echo "$CURRENT - $STEP" | bc); (( $(echo "$NEW < $MIN" | bc -l) )) && NEW=$MIN ;;
  reset) NEW=1.0 ;;
  *)     echo "Usage: $0 {up|down|reset}"; exit 1 ;;
esac

xrandr --output "$DISPLAY_NAME" --brightness "$NEW"
