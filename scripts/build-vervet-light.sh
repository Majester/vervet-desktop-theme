#!/bin/bash
set -e

THEME_NAME="Vervet-Light"
THEME_BASE="${1:-$HOME/.themes}"
DEST_DIR="$THEME_BASE/$THEME_NAME"

if [ -d "/usr/share/themes/Mint-Y" ]; then
    SOURCE_THEME="/usr/share/themes/Mint-Y"
    BASE_TYPE="mint"
elif [ -d "/usr/share/themes/Yaru" ]; then
    SOURCE_THEME="/usr/share/themes/Yaru"
    BASE_TYPE="yaru"
else
    echo "Error: Neither Mint-Y nor Yaru found in /usr/share/themes."
    exit 1
fi

echo "Building $THEME_NAME from $SOURCE_THEME..."
mkdir -p "$THEME_BASE"
rm -rf "$DEST_DIR"
cp -r "$SOURCE_THEME" "$DEST_DIR"

sed -i \
    -e "s/Name=Mint-Y/Name=$THEME_NAME/g" \
    -e "s/GtkTheme=Mint-Y/GtkTheme=$THEME_NAME/g" \
    -e "s/MetacityTheme=Mint-Y/MetacityTheme=$THEME_NAME/g" \
    -e "s/Name=Yaru/Name=$THEME_NAME/g" \
    -e "s/GtkTheme=Yaru/GtkTheme=$THEME_NAME/g" \
    -e "s/MetacityTheme=Yaru/MetacityTheme=$THEME_NAME/g" \
    "$DEST_DIR/index.theme"

find "$DEST_DIR" -type f \( -name "*.css" -o -name "*.svg" -o -name "*.rc" \) -exec sed -i \
    -e 's/#92b372/#5BC2C7/gi' \
    -e 's/#8fa876/#5BC2C7/gi' \
    -e 's/#e95420/#5BC2C7/gi' \
    -e 's/#eb6536/#5BC2C7/gi' \
    -e 's/#f5f5f5/#CFC9BA/gi' \
    -e 's/#f7f7f7/#CFC9BA/gi' \
    -e 's/#ebebeb/#C4BDB0/gi' \
    -e 's/#e0e0e0/#B9B1A3/gi' \
    -e 's/#303030/#2E2B2A/gi' \
    -e 's/#3d3d3d/#2E2B2A/gi' \
    -e 's/#404040/#2E2B2A/gi' \
    -e 's/#f04a50/#D9383A/gi' \
    -e 's/#cc575d/#D9383A/gi' \
    -e 's/#c7162b/#D9383A/gi' {} +

if [ -f "$DEST_DIR/gtk-3.0/gtk.css" ]; then
    cat << 'EOF' >> "$DEST_DIR/gtk-3.0/gtk.css"

/* Custom Vervet-Light GTK Overrides */
window, .background {
    background-color: #CFC9BA;
    color: #2E2B2A;
}
headerbar, .titlebar {
    background-color: #C4BDB0;
    color: #2E2B2A;
    border-bottom: 1px solid #A57F56;
}
button.suggested-action {
    background-color: #5BC2C7;
    color: #2E2B2A;
    border-color: #48A8AD;
}
button.destructive-action {
    background-color: #D9383A;
    color: #CFC9BA;
}
EOF
fi

if [ -d "$DEST_DIR/gtk-4.0" ] && [ -f "$DEST_DIR/gtk-3.0/gtk.css" ]; then
    cp "$DEST_DIR/gtk-3.0/gtk.css" "$DEST_DIR/gtk-4.0/gtk.css"
fi

if [ "$BASE_TYPE" = "mint" ] && [ -f "$DEST_DIR/cinnamon/cinnamon.css" ]; then
    cat << 'EOF' >> "$DEST_DIR/cinnamon/cinnamon.css"

/* Custom Vervet-Light Cinnamon Overrides */
stage { color: #2E2B2A; }
.panel-top, .panel-bottom, .panel-left, .panel-right {
    background-color: #CFC9BA;
    color: #2E2B2A;
    border-top: 1px solid #A57F56;
}
.window-list-item-box:active,
.window-list-item-box:checked,
.window-list-item-box:focus {
    background-color: rgba(91, 194, 199, 0.35);
    border-bottom: 2px solid #5BC2C7;
}
.menu {
    background-color: #CFC9BA;
    border: 1px solid #A57F56;
    color: #2E2B2A;
}
EOF
fi

chmod -R a+rX "$DEST_DIR"
echo "Created $DEST_DIR"

