#!/bin/bash
# i3lock script — takes a screenshot, blurs it, darkens it, and locks
# Requires: scrot, imagemagick (convert), i3lock
# Bound to: mod+Shift+x

TMPIMG="/tmp/lockscreen.png"

# Take screenshot
scrot "$TMPIMG"

# Apply gaussian blur and darken for a nice lock screen effect
convert "$TMPIMG" \
    -blur 0x8 \
    -modulate 60 \
    -fill black -colorize 20% \
    "$TMPIMG"

# Lock with the blurred image
# -t: tile the image, -e: ignore empty passwords, -f: show failed attempts
i3lock -i "$TMPIMG" -t -e -f

# Clean up
rm -f "$TMPIMG"
