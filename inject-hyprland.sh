#!/usr/bin/env bash

# =========================
# ROOT PROJECT
# =========================
ROOT="../Hyprland"

# =========================
# TARGET FILE 1 (Fish)
# =========================
FISH_FILE="$ROOT/user/.config/fish/config.fish"

MARKER="# Triger-Add"

# =========================
# TARGET FILE 2 (Hyprland)
# =========================
HYPR_FILE="$ROOT/user/.config/hypr/hyprland.conf"

# =========================
# COMMANDS YANG MAU DIINJECT
# =========================
COMMANDS=(
"    # command 1"
"    # command 2"
"    # command 3"
)

# =========================
# VALIDASI FILE FISH
# =========================
if [ ! -f "$FISH_FILE" ]; then
  echo "File tidak ditemukan: $FISH_FILE"
  exit 1
fi

# =========================
# VALIDASI FILE HYPRLAND
# =========================
if [ ! -f "$HYPR_FILE" ]; then
  echo "File tidak ditemukan: $HYPR_FILE"
  exit 1
fi

# =========================
# PROSES INJECT FISH
# =========================
awk -v marker="$MARKER" '
{
  print
  if ($0 ~ marker) {
    while ((getline line < "/dev/stdin") > 0) {
      print line
    }
  }
}
' "$FISH_FILE" < <(printf "%s\n" "${COMMANDS[@]}") > "$FISH_FILE.tmp" && mv "$FISH_FILE.tmp" "$FISH_FILE"

echo "Inject config.fish selesai."

# =========================
# PROSES REPLACE HYPRLAND
# =========================
sed -i 's|monitor= HDMI-A-1, 1920x1080@100, 0x0, 1|monitor= HDMI-A-2, 1920x1080@100, 0x0, 1\nmonitor= DP-1, disable|' "$HYPR_FILE"

echo "Update hyprland.conf selesai."


# =========================
# LINK FOLDER CACHYOS
# =========================

SOURCE_DIR="./CachyOS"
TARGET_DIR="$ROOT/user/File/Script"
LINK_NAME="$TARGET_DIR/CachyOS"

# Validasi source folder
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Folder sumber tidak ditemukan: $SOURCE_DIR"
  exit 1
fi

# Hapus link lama jika sudah ada
if [ -L "$LINK_NAME" ] || [ -e "$LINK_NAME" ]; then
  rm -rf "$LINK_NAME"
fi

# Buat symbolic link
ln -s "$(realpath "$SOURCE_DIR")" "$LINK_NAME"

echo "Symlink CachyOS berhasil dibuat."


# =========================
# UPDATE mpvpaper OUTPUT
# =========================

MPV_FILE="$ROOT/user/File/Script/mpvpaper/mpvpaper.sh"

if [ ! -f "$MPV_FILE" ]; then
  echo "File tidak ditemukan: $MPV_FILE"
else
  sed -i 's|OUTPUT_NAME="HDMI-A-1"|OUTPUT_NAME="HDMI-A-2"|' "$MPV_FILE"
  echo "mpvpaper OUTPUT_NAME berhasil diupdate ke DP-1."
fi