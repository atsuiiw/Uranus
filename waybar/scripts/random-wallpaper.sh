#!/usr/bin/env bash
set -euo pipefail

wallpaper_dir="$HOME/Pictures/wallpapers"
mapfile -t wallpapers < <(find "$wallpaper_dir" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' -o -iname '*.bmp' \))

[ ${#wallpapers[@]} -eq 0 ] && exit 1

wallpaper="${wallpapers[RANDOM % ${#wallpapers[@]}]}"
hyprctl hyprpaper wallpaper "eDP-1, $wallpaper, cover"
