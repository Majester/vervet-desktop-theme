#!/bin/bash
set -e

THEME_NAME="Vervet-Dark"
THEME_BASE="${1:-$HOME/.themes}"
DEST_DIR="$THEME_BASE/$THEME_NAME"

if [ -d "/usr/share/themes/Mint-Y-Dark" ]; then
    SOURCE_THEME="/usr/share/themes/Mint-Y-Dark"
    BASE_TYPE="mint"
elif [ -d "/usr/share/themes/Yaru-dark" ]; then
    SOURCE_THEME="/usr/share/themes/Yaru-dark"
    BASE_TYPE="yaru"
else
    echo "Error: Neither Mint-Y-Dark nor Yaru-dark found in /usr/share/themes."
    exit 1
fi

echo "Building $THEME_NAME from $SOURCE_THEME..."
mkdir -p "$THEME_BASE"
rm -rf "$DEST_DIR"
cp -r "$SOURCE_THEME" "$DEST_DIR"

sed -i -e "s/Mint-Y-Dark/$THEME_NAME/g" -e "s/Yaru-dark/$THEME_NAME/g" "$DEST_DIR/index.theme"

# Swap Mint-Y greens (#92b372, #8fa876) & Yaru oranges (#E95420, #eb6536) -> Electric Turquoise (#5BC2C7)
# Swap dark neutrals -> Charcoal Shadow (#2E2B2A) & light text -> Warm Silver Fur (#CFC9BA)
find "$DEST_DIR" -type f \( -name "*.css" -o -name "*.svg" -o -name "*.rc" \) -exec sed -i \
    -e 's/#92b372/#5BC2C7/gi' \
    -e 's/#8fa876/#5BC2C7/gi' \
    -e 's/#e95420/#5BC2C7/gi' \
    -e 's/#eb6536/#5BC2C7/gi' \
    -e 's/#2f2f2f/#2E2B2A/gi' \
    -e 's/#2b2b2b/#2E2B2A/gi' \
    -e 's/#2c2c2c/#2E2B2A/gi' \
    -e 's/#383838/#373332/gi' \
    -e 's/#d3d3d3/#CFC9BA/gi' \
    -e 's/#f04a50/#D9383A/gi' \
    -e 's/#cc575d/#D9383A/gi' \
    -e 's/#c7162b/#D9383A/gi' {} +

if [ "$BASE_TYPE" = "mint" ] && [ -f "$DEST_DIR/cinnamon/cinnamon.css" ]; then
    cat << 'EOF' >> "$DEST_DIR/cinnamon/cinnamon.css"

/* Custom Vervet-Dark Cinnamon Overrides */
stage { color: #CFC9BA; }
.panel-top, .panel-bottom, .panel-left, .panel-right {
    background-color: #2E2B2A;
    color: #CFC9BA;
}
.window-list-item-box:active,
.window-list-item-box:checked,
.window-list-item-box:focus {
    background-color: rgba(91, 194, 199, 0.25);
    border-bottom: 2px solid #5BC2C7;
}
.menu-favorites-box {
    background-color: #262322;
    border: 1px solid #A57F56;
}
EOF
fi

chmod -R a+rX "$DEST_DIR"
echo "Created $DEST_DIR"

