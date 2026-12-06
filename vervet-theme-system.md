# Vervet Design System & Linux Mint Desktop Theme

A complete dark and light color system derived from the Vervet palette, covering web stylesheets, Linux Mint (Cinnamon/GTK) themes, Papirus icons, wallpapers, and a system-theme-tracking terminal profile.

---

## 1. Color Specifications

| Swatch Name | Hex | Pantone (Approx.) | RGB | CMYK | HSL | LAB | LCH |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Warm Silver Fur** | `#CFC9BA` | PANTONE 400 C | `207, 201, 186` | `0%, 3%, 10%, 19%` | `43°, 18%, 77%` | `81.1, -0.5, 8.2` | `81.1, 8.2, 93.5°` |
| **Golden Ochre** | `#A57F56` | PANTONE 4645 C | `165, 127, 86` | `0%, 23%, 48%, 35%` | `31°, 31%, 49%` | `55.9, 9.4, 27.9` | `55.9, 29.4, 71.4°` |
| **Charcoal Shadow** | `#2E2B2A` | PANTONE Black 7 C | `46, 43, 42` | `0%, 7%, 9%, 82%` | `15°, 5%, 17%` | `17.8, 1.1, 1.1` | `17.8, 1.6, 45.1°` |
| **Foliage Green** | `#6B8E4E` | PANTONE 7495 C | `107, 142, 78` | `25%, 0%, 45%, 44%` | `93°, 29%, 43%` | `55.1, -24.1, 30.1` | `55.1, 38.6, 128.7°` |
| **Electric Turquoise** | `#5BC2C7` | PANTONE 325 C | `91, 194, 199` | `54%, 3%, 0%, 22%` | `183°, 49%, 57%` | `72.8, -28.3, -11.6` | `72.8, 30.6, 202.3°` |
| **Crimson Coral** | `#D9383A` | PANTONE 179 C | `217, 56, 58` | `0%, 74%, 73%, 15%` | `359°, 68%, 54%` | `49.4, 61.7, 37.3` | `49.4, 72.1, 31.2°` |

---

## 2. Web Stylesheets (CSS, Tailwind, SCSS)

### CSS Custom Properties & Utility Classes
```css
:root {
  --color-warm-silver-fur: #CFC9BA;
  --color-golden-ochre: #A57F56;
  --color-charcoal-shadow: #2E2B2A;
  --color-foliage-green: #6B8E4E;
  --color-electric-turquoise: #5BC2C7;
  --color-crimson-coral: #D9383A;
}

.bg-warm-silver-fur { background-color: var(--color-warm-silver-fur); }
.bg-golden-ochre { background-color: var(--color-golden-ochre); }
.bg-charcoal-shadow { background-color: var(--color-charcoal-shadow); }
.bg-foliage-green { background-color: var(--color-foliage-green); }
.bg-electric-turquoise { background-color: var(--color-electric-turquoise); }
.bg-crimson-coral { background-color: var(--color-crimson-coral); }

.text-warm-silver-fur { color: var(--color-warm-silver-fur); }
.text-golden-ochre { color: var(--color-golden-ochre); }
.text-charcoal-shadow { color: var(--color-charcoal-shadow); }
.text-foliage-green { color: var(--color-foliage-green); }
.text-electric-turquoise { color: var(--color-electric-turquoise); }
.text-crimson-coral { color: var(--color-crimson-coral); }

.border-warm-silver-fur { border-color: var(--color-warm-silver-fur); }
.border-golden-ochre { border-color: var(--color-golden-ochre); }
.border-charcoal-shadow { border-color: var(--color-charcoal-shadow); }
.border-foliage-green { border-color: var(--color-foliage-green); }
.border-electric-turquoise { border-color: var(--color-electric-turquoise); }
.border-crimson-coral { border-color: var(--color-crimson-coral); }
```

### Tailwind CSS (`tailwind.config.js`)
```javascript
module.exports = {
  theme: {
    extend: {
      colors: {
        'warm-silver-fur': '#CFC9BA',
        'golden-ochre': '#A57F56',
        'charcoal-shadow': '#2E2B2A',
        'foliage-green': '#6B8E4E',
        'electric-turquoise': '#5BC2C7',
        'crimson-coral': '#D9383A',
      },
    },
  },
  plugins: [],
};
```

### SCSS Map & Loop (`_palette.scss`)
```scss
$palette: (
  'warm-silver-fur': #CFC9BA,
  'golden-ochre': #A57F56,
  'charcoal-shadow': #2E2B2A,
  'foliage-green': #6B8E4E,
  'electric-turquoise': #5BC2C7,
  'crimson-coral': #D9383A
);

:root {
  @each $name, $hex in $palette {
    --color-#{$name}: #{$hex};
  }
}

@each $name, $hex in $palette {
  .bg-#{$name} { background-color: var(--color-#{$name}); }
  .text-#{$name} { color: var(--color-#{$name}); }
  .border-#{$name} { border-color: var(--color-#{$name}); }
  .hover\:bg-#{$name}:hover { background-color: var(--color-#{$name}); }
  .hover\:text-#{$name}:hover { color: var(--color-#{$name}); }
}
```

---

## 3. Linux Mint / Cinnamon Desktop Themes

### Dark Mode (`build-vervet-theme.sh`)
```bash
#!/bin/bash
THEME_NAME="Vervet-Dark"
SOURCE_THEME="/usr/share/themes/Mint-Y-Dark"
DEST_DIR="$HOME/.themes/$THEME_NAME"

if [ ! -d "$SOURCE_THEME" ]; then
    echo "Error: $SOURCE_THEME not found. Make sure mint-themes is installed."
    exit 1
fi

mkdir -p "$HOME/.themes"
rm -rf "$DEST_DIR"
cp -r "$SOURCE_THEME" "$DEST_DIR"
sed -i "s/Mint-Y-Dark/$THEME_NAME/g" "$DEST_DIR/index.theme"

find "$DEST_DIR" -type f \( -name "*.css" -o -name "*.svg" -o -name "*.rc" \) -exec sed -i \
    -e 's/#92b372/#5BC2C7/gi' \
    -e 's/#8fa876/#5BC2C7/gi' \
    -e 's/#2f2f2f/#2E2B2A/gi' \
    -e 's/#2b2b2b/#2E2B2A/gi' \
    -e 's/#383838/#373332/gi' \
    -e 's/#d3d3d3/#CFC9BA/gi' \
    -e 's/#f04a50/#D9383A/gi' \
    -e 's/#cc575d/#D9383A/gi' {} +

cat << 'EOF' >> "$DEST_DIR/cinnamon/cinnamon.css"
stage { color: #CFC9BA; }
.panel-top, .panel-bottom, .panel-left, .panel-right { background-color: #2E2B2A; color: #CFC9BA; }
.window-list-item-box:active, .window-list-item-box:checked, .window-list-item-box:focus {
    background-color: rgba(91, 194, 199, 0.25);
    border-bottom: 2px solid #5BC2C7;
}
.menu-favorites-box { background-color: #262322; border: 1px solid #A57F56; }
EOF

echo "Theme '$THEME_NAME' created at $DEST_DIR"
```

### Light Mode (`build-vervet-light.sh`)
```bash
#!/bin/bash
THEME_NAME="Vervet-Light"
SOURCE_THEME="/usr/share/themes/Mint-Y"
DEST_DIR="$HOME/.themes/$THEME_NAME"

if [ ! -d "$SOURCE_THEME" ]; then
    echo "Error: $SOURCE_THEME not found. Make sure mint-themes is installed."
    exit 1
fi

mkdir -p "$HOME/.themes"
rm -rf "$DEST_DIR"
cp -r "$SOURCE_THEME" "$DEST_DIR"
sed -i "s/Name=Mint-Y/Name=$THEME_NAME/g" "$DEST_DIR/index.theme"
sed -i "s/GtkTheme=Mint-Y/GtkTheme=$THEME_NAME/g" "$DEST_DIR/index.theme"
sed -i "s/MetacityTheme=Mint-Y/MetacityTheme=$THEME_NAME/g" "$DEST_DIR/index.theme"

find "$DEST_DIR" -type f \( -name "*.css" -o -name "*.svg" -o -name "*.rc" \) -exec sed -i \
    -e 's/#92b372/#5BC2C7/gi' \
    -e 's/#8fa876/#5BC2C7/gi' \
    -e 's/#f5f5f5/#CFC9BA/gi' \
    -e 's/#ebebeb/#C4BDB0/gi' \
    -e 's/#e0e0e0/#B9B1A3/gi' \
    -e 's/#303030/#2E2B2A/gi' \
    -e 's/#404040/#2E2B2A/gi' \
    -e 's/#f04a50/#D9383A/gi' \
    -e 's/#cc575d/#D9383A/gi' {} +

cat << 'EOF' >> "$DEST_DIR/gtk-3.0/gtk.css"
window, .background { background-color: #CFC9BA; color: #2E2B2A; }
headerbar, .titlebar { background-color: #C4BDB0; color: #2E2B2A; border-bottom: 1px solid #A57F56; }
button.suggested-action { background-color: #5BC2C7; color: #2E2B2A; border-color: #48A8AD; }
button.destructive-action { background-color: #D9383A; color: #CFC9BA; }
EOF

cp "$DEST_DIR/gtk-3.0/gtk.css" "$DEST_DIR/gtk-4.0/gtk.css" 2>/dev/null || true

cat << 'EOF' >> "$DEST_DIR/cinnamon/cinnamon.css"
stage { color: #2E2B2A; }
.panel-top, .panel-bottom, .panel-left, .panel-right { background-color: #CFC9BA; color: #2E2B2A; border-top: 1px solid #A57F56; }
.window-list-item-box:active, .window-list-item-box:checked, .window-list-item-box:focus {
    background-color: rgba(91, 194, 199, 0.35);
    border-bottom: 2px solid #5BC2C7;
}
.menu { background-color: #CFC9BA; border: 1px solid #A57F56; color: #2E2B2A; }
EOF

echo "Light theme '$THEME_NAME' created at $DEST_DIR"
```

---

## 4. Icons (`Papirus-Dark` & `Papirus-Light` with Cyan Folders)

```bash
# 1. Install Papirus icons and the papirus-folders utility
sudo apt update && sudo apt install -y papirus-icon-theme
wget -qO- https://githubusercontent.com | sh

# 2. Tint both dark and light folder sets to cyan (#5BC2C7 match)
papirus-folders -C cyan --theme Papirus-Dark
papirus-folders -C cyan --theme Papirus-Light
```

* Pair **`Papirus-Dark`** with **`Vervet-Dark`**.
* Pair **`Papirus-Light`** with **`Vervet-Light`**.

---

## 5. Automatic Light/Dark Theme & Cursor Sync

1. Install the **Automatic dark/light themes** Cinnamon applet (*Panel → Right-click → Applets → Download*) and save your **Vervet-Light** (`Vervet-Light` + `Papirus-Light` + light wallpaper) and **Vervet-Dark** (`Vervet-Dark` + `Papirus-Dark` + dark wallpaper) presets.
2. Add `~/.local/bin/vervet-cursor-sync.sh` to **Startup Applications** so the Mouse Pointer switches automatically alongside the applet:

```bash
#!/bin/bash
# Watches Cinnamon theme changes and swaps the Mouse Pointer to match
gsettings monitor org.cinnamon.desktop.interface gtk-theme | while read -r line; do
    if [[ "$line" == *"Vervet-Dark"* ]]; then
        gsettings set org.cinnamon.desktop.interface cursor-theme "Bibata-Modern-Classic"
    elif [[ "$line" == *"Vervet-Light"* ]]; then
        gsettings set org.cinnamon.desktop.interface cursor-theme "Bibata-Modern-Ice"
    fi
done
```
*(Run `chmod +x ~/.local/bin/vervet-cursor-sync.sh` after saving.)*

---

## 6. Terminal Color Schemes

### GNOME Terminal: Single System-Tracking Profile (`Vervet`)
Run this script to create a single **`Vervet`** profile that tracks `Vervet-Dark` (`#2E2B2A` bg / `#CFC9BA` fg) and `Vervet-Light` (`#CFC9BA` bg / `#2E2B2A` fg) automatically while applying the custom 16-color Vervet ANSI palette:

```bash
#!/bin/bash
PROFILE_NAME="Vervet"
PROFILE_SLUG=$(uuidgen)
DCONF_PATH="/org/gnome/terminal/legacy/profiles:"

EXISTING_PROFILES=$(dconf read $DCONF_PATH/list | tr -d "[]'")
if [ -z "$EXISTING_PROFILES" ]; then
    dconf write $DCONF_PATH/list "['$PROFILE_SLUG']"
else
    dconf write $DCONF_PATH/list "['${EXISTING_PROFILES//, /\', \'}', '$PROFILE_SLUG']"
fi

dconf write $DCONF_PATH/:$PROFILE_SLUG/visible-name "'$PROFILE_NAME'"
dconf write $DCONF_PATH/:$PROFILE_SLUG/use-theme-colors "true"
dconf write $DCONF_PATH/:$PROFILE_SLUG/bold-is-bright "false"
dconf write $DCONF_PATH/:$PROFILE_SLUG/palette "['#2E2B2A', '#D9383A', '#6B8E4E', '#A57F56', '#4CA3A8', '#B85D6F', '#5BC2C7', '#CFC9BA', '#4A4544', '#E85A5C', '#82A862', '#C29A6E', '#72D2D7', '#D17A8C', '#7CE0E5', '#E5E0D3']"
dconf write $DCONF_PATH/default "'$PROFILE_SLUG'"

echo "GNOME Terminal profile '$PROFILE_NAME' created with system-theme tracking!"

### Tilix (`~/.config/tilix/schemes/Vervet.json`)
```json
{
    "name": "Vervet",
    "comment": "Custom theme based on the Vervet Monkey palette",
    "use-theme-colors": false,
    "foreground-color": "#CFC9BA",
    "background-color": "#2E2B2A",
    "cursor-foreground-color": "#2E2B2A",
    "cursor-background-color": "#5BC2C7",
    "highlight-foreground-color": "#2E2B2A",
    "highlight-background-color": "#A57F56",
    "use-cursor-color": true,
    "use-highlight-color": true,
    "palette": [
        "#2E2B2A", "#D9383A", "#6B8E4E", "#A57F56",
        "#4CA3A8", "#B85D6F", "#5BC2C7", "#CFC9BA",
        "#4A4544", "#E85A5C", "#82A862", "#C29A6E",
        "#72D2D7", "#D17A8C", "#7CE0E5", "#E5E0D3"
    ]
}

### Alacritty (~/.config/alacritty/alacritty.toml)
[colors.primary]
background = "#2E2B2A"
foreground = "#CFC9BA"

[colors.cursor]
text = "#2E2B2A"
cursor = "#5BC2C7"

[colors.selection]
text = "#2E2B2A"
background = "#A57F56"

[colors.normal]
black   = "#2E2B2A"
red     = "#D9383A"
green   = "#6B8E4E"
yellow  = "#A57F56"
blue    = "#4CA3A8"
magenta = "#B85D6F"
cyan    = "#5BC2C7"
white   = "#CFC9BA"

[colors.bright]
black   = "#4A4544"
red     = "#E85A5C"
green   = "#82A862"
yellow  = "#C29A6E"
blue    = "#72D2D7"
magenta = "#D17A8C"
cyan    = "#7CE0E5"
white   = "#E5E0D3"

