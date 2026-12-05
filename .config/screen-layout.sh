#!/bin/sh

if xrandr | grep -q "DP-2 connected"; then
    xrandr \
      --output eDP-1 --mode 1920x1080 --pos 3840x540 --rotate normal \
      --output DP-2 --primary --mode 3840x2160 --pos 0x0 --rotate normal
    
    xdotool mousemove 1282 750
else
    xrandr --output eDP-1 --auto --primary
fi
