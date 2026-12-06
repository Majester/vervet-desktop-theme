#!/bin/bash
set -e

SYSTEM_MODE=false

if [[ "$1" == "--system" ]]; then
    SYSTEM_MODE=true
    if [ "$EUID" -ne 0 ]; then
        echo "Error: --system requires root privileges. Run: sudo ./uninstall.sh --system"
        exit 1
    fi
fi

if [ "$SYSTEM_MODE" = true ]; then
    THEME_BASE="/usr/share/themes"
    WALLPAPER_DEST="/usr/share/backgrounds/vervet"
    GNOME_BG_PROPS="/usr/share/gnome-background-properties"
    BIN_DEST="/usr/local/bin"
    echo "=== Uninstalling Vervet Desktop Theme (System-Wide) ==="
else
    THEME_BASE="$HOME/.themes"
    WALLPAPER_DEST="$HOME/.local/share/backgrounds/vervet"
    GNOME_BG_PROPS="$HOME/.local/share/gnome-background-properties"
    BIN_DEST="$HOME/.local/bin"
    echo "=== Uninstalling Vervet Desktop Theme (User-Level) ==="
fi

# 1. Remove GTK / Cinnamon / GNOME themes
rm -rf "$THEME_BASE/Vervet-Dark" "$THEME_BASE/Vervet-Light"
echo "Removed themes from $THEME_BASE"

# 2. Remove wallpapers and GNOME XML background manifest
rm -rf "$WALLPAPER_DEST"
rm -f "$GNOME_BG_PROPS/vervet-wallpapers.xml"
echo "Removed wallpapers and background manifest"

# 3. Remove cursor-sync watcher script
rm -f "$BIN_DEST/vervet-cursor-sync.sh"
echo "Removed cursor-sync script"

# 4. Reset desktop theme to defaults if currently active (user-level only)
if [ "$SYSTEM_MODE" = false ] && command -v gsettings >/dev/null 2>&1; then
    if gsettings writable org.cinnamon.desktop.interface gtk-theme >/dev/null 2>&1; then
        CURRENT_GTK=$(gsettings get org.cinnamon.desktop.interface gtk-theme)
        if [[ "$CURRENT_GTK" == *"Vervet"* ]]; then
            gsettings reset org.cinnamon.theme name 2>/dev/null || true
            gsettings reset org.cinnamon.desktop.interface gtk-theme 2>/dev/null || true
            gsettings reset org.cinnamon.desktop.wm.preferences theme 2>/dev/null || true
            echo "Reset Cinnamon theme to system default."
        fi
    elif gsettings writable org.gnome.desktop.interface gtk-theme >/dev/null 2>&1; then
        CURRENT_GTK=$(gsettings get org.gnome.desktop.interface gtk-theme)
        if [[ "$CURRENT_GTK" == *"Vervet"* ]]; then
            gsettings reset org.gnome.desktop.interface gtk-theme 2>/dev/null || true
            echo "Reset GNOME theme to system default."
        fi
    fi
fi

echo "=== Uninstallation complete! ==="

