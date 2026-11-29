#!/usr/bin/env bash

if pgrep -f "[f]loating-bluetui" >/dev/null; then
  pkill -f "[f]loating-bluetui"
else
  kitty --class floating-bluetui -e bluetui &
fi
