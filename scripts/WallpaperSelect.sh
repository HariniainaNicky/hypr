#!/bin/bash

WALLPAPER_DIR="$HOME/Images/wallpaper"
ROFI_CONFIG="$HOME/.config/rofi/config-wallpaper.rasi"

if [ ! -d "$WALLPAPER_DIR" ]; then
    notify-send "Wallpaper" "Directory not found: $WALLPAPER_DIR"
    exit 1
fi

if pidof rofi >/dev/null; then
    pkill rofi
    sleep 0.3
fi

# Step 1: Pick a color folder

FOLDERS=()
while IFS= read -r -d '' dir; do
    FOLDERS+=("$dir")
done < <(find "$WALLPAPER_DIR" -mindepth 1 -maxdepth 1 -type d -print0 | sort -z)

if [ ${#FOLDERS[@]} -eq 0 ]; then
    notify-send "Wallpaper" "No subfolders found in $WALLPAPER_DIR"
    exit 1
fi

folder_menu() {
    for folder in "${FOLDERS[@]}"; do
        folder_name=$(basename "$folder")
        printf "%s\x00icon\x1f%s\n" "$folder_name" "$folder"
    done
}

CHOSEN_FOLDER=$(folder_menu | rofi -dmenu -i -p "Color" -config "$ROFI_CONFIG")
CHOSEN_FOLDER=$(echo "$CHOSEN_FOLDER" | xargs)

if [ -z "$CHOSEN_FOLDER" ]; then
    exit 0
fi

# Step 2: Pick a wallpaper

SEARCH_DIR="$WALLPAPER_DIR/$CHOSEN_FOLDER"

mapfile -d '' PICS < <(find "$SEARCH_DIR" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.gif" \) -print0)

if [ ${#PICS[@]} -eq 0 ]; then
    notify-send "Wallpaper" "No wallpapers found in $SEARCH_DIR"
    exit 1
fi

wallpaper_menu() {
    IFS=$'\n' sorted_options=($(sort <<<"${PICS[*]}"))
    unset IFS

    for pic_path in "${sorted_options[@]}"; do
        pic_name=$(basename "$pic_path")
        name="${pic_name%.*}"
        printf "%s\x00icon\x1f%s\n" "$name" "$pic_path"
    done
}

CHOSEN=$(wallpaper_menu | rofi -dmenu -i -p "Wallpaper" -config "$ROFI_CONFIG")
CHOSEN=$(echo "$CHOSEN" | xargs)

if [ -z "$CHOSEN" ]; then
    exit 0
fi

SELECTED=""
for pic_path in "${PICS[@]}"; do
    pic_name=$(basename "$pic_path")
    name="${pic_name%.*}"
    if [[ "$name" == "$CHOSEN" ]]; then
        SELECTED="$pic_path"
        break
    fi
done

if [ -n "$SELECTED" ]; then
    noctalia msg wallpaper-set "$SELECTED"
fi
