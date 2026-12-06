# Vervet Desktop Theme & Design System

![Vervet Colour Palette](vervet-colour-palette.jpg)

A cohesive dark and light desktop theme suite for **Linux Mint (Cinnamon)** and **Ubuntu (GNOME)** inspired by the Vervet Monkey color palette—pairing earthy neutrals (**Charcoal Shadow**, **Warm Silver Fur**, **Golden Ochre**) with vibrant accents (**Electric Turquoise**, **Crimson Coral**, **Foliage Green**).

Includes GTK3/GTK4/Cinnamon themes, curated light & dark wallpaper slideshow folders, Papirus cyan folder integration, cursor auto-sync, system-tracking terminal profiles, and web stylesheets.

---

## Desktop Screenshots

| Vervet-Dark (Cinnamon / GTK + Papirus-Dark) | Vervet-Light (Cinnamon / GTK + Papirus-Light) |
| :---: | :---: |
| ![Vervet Dark Desktop](screenshots/vervet-dark-desktop.png) | ![Vervet Light Desktop](screenshots/vervet-light-desktop.png) |

---

## Wallpaper Gallery

| Style | Light Mode (`Vervet-Light`) | Dark Mode (`Vervet-Dark`) |
| :--- | :---: | :---: |
| **Origami** | ![Origami Light](wallpapers/light/vervet-light-wallpaper-origami.jpg) | ![Origami Dark](wallpapers/dark/vervet-dark-wallpaper-origami.jpg) |
| **Fuzion** | ![Fuzion Light](wallpapers/light/vervet-light-wallpaper-fuzion.jpg) | ![Fuzion Dark](wallpapers/dark/vervet-dark-wallpaper-fuzion.jpg) |
| **Watercolour** | ![Watercolour Light](wallpapers/light/vervet-light-wallpaper-watercolour.jpg) | ![Watercolour Dark](wallpapers/dark/vervet-dark-wallpaper-watercolour.jpg) |
| **Expressionist** | ![Expressionist Light](wallpapers/light/vervet-light-wallpaper-expressionist.jpg) | ![Expressionist Dark](wallpapers/dark/vervet-dark-wallpaper-expressionist.jpg) |
| **Waves** | ![Waves Light](wallpapers/light/vervet-light-wallpaper-waves.jpg) | ![Waves Dark](wallpapers/dark/vervet-dark-wallpaper-waves.jpg) |
| **Flow** | — | ![Flow Dark](wallpapers/dark/vervet-dark-wallpaper-flow.jpg) |
| **String** | — | ![String Dark](wallpapers/dark/vervet-dark-wallpaper-string.jpg) |

---

## Color Palette

| Swatch Name | Hex | Pantone (Approx.) | RGB | CMYK | HSL |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Warm Silver Fur** | `#CFC9BA` | PANTONE 400 C | `207, 201, 186` | `0%, 3%, 10%, 19%` | `43°, 18%, 77%` |
| **Golden Ochre** | `#A57F56` | PANTONE 4645 C | `165, 127, 86` | `0%, 23%, 48%, 35%` | `31°, 31%, 49%` |
| **Charcoal Shadow** | `#2E2B2A` | PANTONE Black 7 C | `46, 43, 42` | `0%, 7%, 9%, 82%` | `15°, 5%, 17%` |
| **Foliage Green** | `#6B8E4E` | PANTONE 7495 C | `107, 142, 78` | `25%, 0%, 45%, 44%` | `93°, 29%, 43%` |
| **Electric Turquoise** | `#5BC2C7` | PANTONE 325 C | `91, 194, 199` | `54%, 3%, 0%, 22%` | `183°, 49%, 57%` |
| **Crimson Coral** | `#D9383A` | PANTONE 179 C | `217, 56, 58` | `0%, 74%, 73%, 15%` | `359°, 68%, 54%` |

---

## Repository Structure

```text
vervet-desktop-theme/
├── README.md
├── install.sh                                         # User-level or --system installer
├── uninstall.sh                                       # Clean removal script
├── vervet-colour-palette.jpg                          # Color swatch reference
├── vervet-theme-system.md                             # Complete theme & code reference
├── vervet-theme.automatic-light-dark-applet.config.json # Cinnamon applet preset export
├── scripts/
│   ├── build-vervet-dark.sh                           # Builds Vervet-Dark from Mint-Y-Dark or Yaru-dark
│   ├── build-vervet-light.sh                          # Builds Vervet-Light from Mint-Y or Yaru
│   └── vervet-cursor-sync.sh                          # Syncs mouse pointer when GTK theme switches
├── terminal/
│   ├── gnome-terminal.sh                              # Creates system-theme-tracking Vervet profile
│   ├── Vervet.json                                    # Tilix color scheme
│   └── alacritty.toml                                 # Alacritty color scheme
├── screenshots/
│   ├── vervet-dark-desktop.png                        # Vervet-Dark desktop preview
│   └── vervet-light-desktop.png                       # Vervet-Light desktop preview
├── web/
│   ├── vervet-palette.css                             # CSS custom properties & utility classes
│   ├── vervet-palette.scss                            # SCSS map & @each loop
│   └── tailwind.config.js                             # Tailwind CSS color configuration
└── wallpapers/
    ├── light/                                         # Light-mode wallpaper slideshow set
    └── dark/                                          # Dark-mode wallpaper slideshow set
```

---

## Installation

### 1. User-Level Install (Recommended)
Installs themes to `~/.themes`, wallpapers to `~/.local/share/backgrounds/vervet/{light,dark}`, and configures the **Vervet** GNOME Terminal profile:

```bash
git clone https://github.com
cd vervet-desktop-theme
chmod +x install.sh uninstall.sh
./install.sh
```

### 2. System-Wide Install (All Users & Login/Lock Screen)
Installs themes to `/usr/share/themes` and wallpapers to `/usr/share/backgrounds/vervet/{light,dark}` so display managers (LightDM/GDM) can access them:

```bash
sudo ./install.sh --system
```

### 3. Icons & Automatic Day/Night Switching (Linux Mint Cinnamon)
1. **Icons:** Install `papirus-icon-theme` and `papirus-folders`, then tint folders to cyan:
   ```bash
   papirus-folders -C cyan --theme Papirus-Dark
   papirus-folders -C cyan --theme Papirus-Light
   ```
2. **Automatic Theme & Slideshow Switching:**
   * Install the **Automatic dark/light themes** applet (*Panel → Right-click → Applets → Download*).
   * You can import `vervet-theme.automatic-light-dark-applet.config.json` directly in the applet's settings, or save your presets manually pointing to `~/.local/share/backgrounds/vervet/light` and `~/.local/share/backgrounds/vervet/dark`.
3. **Automatic Cursor Sync:** Add `~/.local/bin/vervet-cursor-sync.sh` (or `/usr/local/bin/vervet-cursor-sync.sh`) to **Startup Applications** so your mouse pointer switches automatically alongside the theme.

---

## Uninstallation

* **User-level removal:** `./uninstall.sh`
* **System-wide removal:** `sudo ./uninstall.sh --system`
