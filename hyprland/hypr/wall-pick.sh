#!/usr/bin/env bash
# ~/.config/hypr/wall-pick.sh

WALLPAPER_DIR="$HOME/Pictures/wallpapers"
THUMB_DIR="$HOME/.cache/wallpaper-thumbs"
THUMB_SIZE="400x225"

mkdir -p "$THUMB_DIR"

# Generate thumbnails for any new images
find "$WALLPAPER_DIR" -maxdepth 1 -type f \
    \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" \) | while read -r IMG; do
    BASENAME=$(basename "$IMG")
    THUMB="$THUMB_DIR/$BASENAME"
    if [[ ! -f "$THUMB" ]]; then
        convert "$IMG" -thumbnail "$THUMB_SIZE^" -gravity center \
            -extent "$THUMB_SIZE" "$THUMB"
    fi
done

# Build rofi menu with thumbnail icons
CHOICE=$(rofi -dmenu \
    -i \
    -p "Wallpaper" \
    -show-icons \
    -theme-str '
      window { width: 900px; }
      listview { columns: 4; lines: 3; flow: horizontal; }
      element { orientation: vertical; }
      element-icon { size: 200px; }
      element-text { horizontal-align: 0.5; }
    ' \
    -no-custom \
    < <(find "$WALLPAPER_DIR" -maxdepth 1 -type f \
          \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" \) | \
          sort | while IFS= read -r IMG; do
            BASENAME=$(basename "$IMG")
            printf "%s\x00icon\x1f%s/%s\n" "$BASENAME" "$THUMB_DIR" "$BASENAME"
          done))

[[ -z "$CHOICE" ]] && exit 0

SELECTED="$WALLPAPER_DIR/$CHOICE"

# Persist the choice for every current and future monitor (hyprpaper 0.8).
[[ -f "$SELECTED" ]] || exit 1
CONFIG="$HOME/.config/hypr/hyprpaper.conf"
TMP=$(mktemp "${CONFIG}.XXXXXX") || exit 1
trap 'rm -f "$TMP"' EXIT
# Hyprlang treats # as a comment unless doubled.
ESCAPED_SELECTED=${SELECTED//#/##}
cat > "$TMP" <<EOF
# Selected with Super+W. Empty monitor matches every display.
splash = false
ipc = on

wallpaper {
    monitor =
    path = $ESCAPED_SELECTED
    fit_mode = cover
}
EOF
chmod 644 "$TMP"
cp -p "$CONFIG" "${CONFIG}.previous" || exit 1
mv "$TMP" "$CONFIG" || exit 1

# Restart to clear old per-monitor assignments and read the saved selection.
pkill -x -u "$(id -u)" hyprpaper || true
mkdir -p "$HOME/.cache"
nohup hyprpaper -c "$CONFIG" > "$HOME/.cache/hyprpaper.log" 2>&1 < /dev/null &
