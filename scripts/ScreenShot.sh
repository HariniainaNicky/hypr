#!/bin/bash

save_dir="$HOME/Pictures/Screenshots"
mkdir -p "$save_dir"
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

case "$1" in
    --area)
        grim -g "$(slurp)" "$save_dir/screenshot_${timestamp}.png" && \
            notify-send "Screenshot saved" "$save_dir/screenshot_${timestamp}.png"
        ;;
    --fullscreen)
        grim "$save_dir/screenshot_${timestamp}.png" && \
            notify-send "Screenshot saved" "$save_dir/screenshot_${timestamp}.png"
        ;;
    *)
        echo "Usage: ScreenShot.sh [--area|--fullscreen]"
        exit 1
        ;;
esac
