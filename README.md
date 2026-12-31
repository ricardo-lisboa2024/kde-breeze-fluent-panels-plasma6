# Breeze Fluent Panel Collection (KDE Plasma 6)

![Breeze Fluent Panel Collection Preview](Colors_Palette.jpeg)

I've always missed having more colors for the **KDE** taskbar and, with the help of AI, I decided to create my own **collection of 32 minimalist Plasma Styles** for **KDE Plasma 6** inspired by the classic Windows 10/11 taskbar color palette, tuned for high contrast with white taskbar icons and text.

Each style applies a rich accent color **exclusively** to the panel/taskbar—supporting Opaque, Adaptive, and Translucent panel modes—while keeping the clean **Breeze** look for windows, menus, and pop-ups with **zero** third-party widgets or background scripts.

## Requirements

- KDE Plasma 6 with the Breeze Dark theme, shipped with the desktop
  (`/usr/share/plasma/desktoptheme/breeze-dark`). The build script copies it.
- `bash`, `tar` and `sed`.
- `kbuildsycoca6` (package `kservice`) to refresh the style list right away;
  without it, log out and back in.
- No root access: the styles are installed under
  `~/.local/share/plasma/desktoptheme/`.

---

## Available Colors

| Theme Name | Style ID | HEX | RGB |
| :--- | :--- | :---: | :---: |
| **Breeze Fluent Navy Blue** | `breeze-fluent-navy-blue` | `#10253F` | `16, 37, 63` |
| **Breeze Fluent Default Blue** | `breeze-fluent-default-blue` | `#005A9E` | `0, 90, 158` |
| **Breeze Fluent Cobalt** | `breeze-fluent-cobalt` | `#004E8C` | `0, 78, 140` |
| **Breeze Fluent Teal** | `breeze-fluent-teal` | `#005F56` | `0, 95, 86` |
| **Breeze Fluent Mint Dark** | `breeze-fluent-mint-dark` | `#016658` | `1, 102, 88` |
| **Breeze Fluent Emerald** | `breeze-fluent-emerald` | `#0C5E0C` | `12, 94, 12` |
| **Breeze Fluent Crimson** | `breeze-fluent-crimson` | `#A80E1A` | `168, 14, 26` |
| **Breeze Fluent Brick Red** | `breeze-fluent-brick-red` | `#962225` | `150, 34, 37` |
| **Breeze Fluent Plum** | `breeze-fluent-plum` | `#661173` | `102, 17, 115` |
| **Breeze Fluent Iris** | `breeze-fluent-iris` | `#4B49A6` | `75, 73, 166` |
| **Breeze Fluent Violet** | `breeze-fluent-violet` | `#563880` | `86, 56, 128` |
| **Breeze Fluent Slate** | `breeze-fluent-slate` | `#3A3837` | `58, 56, 55` |
| **Breeze Fluent Steel** | `breeze-fluent-steel` | `#3C4552` | `60, 69, 82` |
| **Breeze Fluent Storm** | `breeze-fluent-storm` | `#363E42` | `54, 62, 66` |
| **Breeze Fluent Charcoal** | `breeze-fluent-charcoal` | `#181818` | `24, 24, 24` |
| **Breeze Fluent Bloom Blue** | `breeze-fluent-bloom-blue` | `#004578` | `0, 69, 120` |
| **Breeze Fluent Royal Blue** | `breeze-fluent-royal-blue` | `#103F91` | `16, 63, 145` |
| **Breeze Fluent Cerulean** | `breeze-fluent-cerulean` | `#005A78` | `0, 90, 120` |
| **Breeze Fluent Ocean Teal** | `breeze-fluent-ocean-teal` | `#035C54` | `3, 92, 84` |
| **Breeze Fluent Sage Green** | `breeze-fluent-sage-green` | `#1F5E3B` | `31, 94, 59` |
| **Breeze Fluent Forest Green** | `breeze-fluent-forest-green` | `#0F5C1E` | `15, 92, 30` |
| **Breeze Fluent Amber Gold** | `breeze-fluent-amber-gold` | `#8A4F00` | `138, 79, 0` |
| **Breeze Fluent Terracotta** | `breeze-fluent-terracotta` | `#8F321E` | `143, 50, 30` |
| **Breeze Fluent Crimson Rose** | `breeze-fluent-crimson-rose` | `#8C1D29` | `140, 29, 41` |
| **Breeze Fluent Magenta Plum** | `breeze-fluent-magenta-plum` | `#731A5E` | `115, 26, 94` |
| **Breeze Fluent Orchid Purple** | `breeze-fluent-orchid-purple` | `#55348C` | `85, 52, 140` |
| **Breeze Fluent Periwinkle** | `breeze-fluent-periwinkle` | `#3B4B8C` | `59, 75, 140` |
| **Breeze Fluent Mica Slate** | `breeze-fluent-mica-slate` | `#323A45` | `50, 58, 69` |
| **Breeze Fluent Graphite** | `breeze-fluent-graphite` | `#36383B` | `54, 56, 59` |
| **Breeze Fluent Warm Taupe** | `breeze-fluent-warm-taupe` | `#4A433E` | `74, 67, 62` |
| **Breeze Fluent Obsidian** | `breeze-fluent-obsidian` | `#1C1E21` | `28, 30, 33` |
| **Breeze Fluent Cold Blue** | `breeze-fluent-cold-blue` | `#005467` | `0, 84, 103` |

---

## Method 1: Install All Colors via Script (Recommended)

1. Clone this repository:
   ```bash
   git clone https://github.com/ricardo-lisboa2024/kde-breeze-fluent-panels-plasma6.git
   cd kde-breeze-fluent-panels-plasma6
   ```

2. Run the automated installer (builds and installs all 32 styles locally):
   ```bash
   chmod +x build-fluent-styles.sh install-all.sh
   ./install-all.sh
   ```

3. Open **System Settings > Colors & Themes > Plasma Style** and select any **Breeze Fluent** variant.
4. *(Optional)* Right-click your panel > **Show Panel Configuration** > **Opacity** to switch between **Opaque**, **Adaptive**, or **Translucent**.

---

## Method 2: Install a Single Color Manually

If you only want one specific color without cloning the repository:

1. Download the desired `.tar.gz` archive from the **[Releases](https://github.com/ricardo-lisboa2024/kde-breeze-fluent-panels-plasma6/releases)** page (or directly from the **KDE Store**).
2. Extract it into your local Plasma themes directory:
   ```bash
   tar -xzf breeze-fluent-default-blue.tar.gz -C ~/.local/share/plasma/desktoptheme/
   ```
3. Select it in **System Settings > Colors & Themes > Plasma Style**.

---

## Building Packages from Scratch

To regenerate the `.tar.gz` archives inside the `dist/` directory:

```bash
./build-fluent-styles.sh
```

The archives in `dist/` are committed output of that script, so commit them
again after changing the palette or the metadata. The author name written into
each `metadata.json` can be overridden:

```bash
AUTHOR="Your Name" ./build-fluent-styles.sh
```

---

## License & Disclaimer

Copyright (C) 2026 Ricardo Lisboa

The Plasma styles are licensed under the **GNU Lesser General Public License,
version 2.1 or any later version** (LGPL-2.1-or-later), matching the upstream
KDE Breeze theme they are derived from: the build script copies
`/usr/share/plasma/desktoptheme/breeze-dark` and only changes the panel colors.
The generator scripts in this repository use the same license. You may copy,
modify and redistribute the styles under those terms, without warranty; the
full text is in [LICENSE](LICENSE).

**Disclaimer:** Windows is a registered trademark of Microsoft Corporation. This is an independent open-source community project inspired by its classic color palette and is not affiliated with, endorsed, or sponsored by Microsoft.


