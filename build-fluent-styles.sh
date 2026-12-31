#!/usr/bin/env bash
# SPDX-License-Identifier: LGPL-2.1-or-later
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# ==============================================================================
# Breeze Fluent Panel Collection - KDE Plasma 6 Style Generator
# ==============================================================================

SOURCE_THEME="/usr/share/plasma/desktoptheme/breeze-dark"
BUILD_DIR="./build"
DIST_DIR="./dist"
AUTHOR="${AUTHOR:-Ricardo Lisboa}"

if [ ! -d "$SOURCE_THEME" ]; then
    echo "Error: Base theme not found at $SOURCE_THEME"
    exit 1
fi

rm -rf "$BUILD_DIR" "$DIST_DIR"
mkdir -p "$BUILD_DIR" "$DIST_DIR"

# High-contrast panel palette inspired by classic Windows 10/11 colors (ID | Display Name | RGB | HEX)
PALETTE=(
    # Windows 10 palette
    "breeze-fluent-navy-blue|Breeze Fluent Navy Blue|16,37,63|#10253F"
    "breeze-fluent-default-blue|Breeze Fluent Default Blue|0,90,158|#005A9E"
    "breeze-fluent-cobalt|Breeze Fluent Cobalt|0,78,140|#004E8C"
    "breeze-fluent-teal|Breeze Fluent Teal|0,95,86|#005F56"
    "breeze-fluent-mint-dark|Breeze Fluent Mint Dark|1,102,88|#016658"
    "breeze-fluent-emerald|Breeze Fluent Emerald|12,94,12|#0C5E0C"
    "breeze-fluent-crimson|Breeze Fluent Crimson|168,14,26|#A80E1A"
    "breeze-fluent-brick-red|Breeze Fluent Brick Red|150,34,37|#962225"
    "breeze-fluent-plum|Breeze Fluent Plum|102,17,115|#661173"
    "breeze-fluent-iris|Breeze Fluent Iris|75,73,166|#4B49A6"
    "breeze-fluent-violet|Breeze Fluent Violet|86,56,128|#563880"
    "breeze-fluent-slate|Breeze Fluent Slate|58,56,55|#3A3837"
    "breeze-fluent-steel|Breeze Fluent Steel|60,69,82|#3C4552"
    "breeze-fluent-storm|Breeze Fluent Storm|54,62,66|#363E42"
    "breeze-fluent-charcoal|Breeze Fluent Charcoal|24,24,24|#181818"
    # Windows 11 palette
    "breeze-fluent-bloom-blue|Breeze Fluent Bloom Blue|0,69,120|#004578"
    "breeze-fluent-royal-blue|Breeze Fluent Royal Blue|16,63,145|#103F91"
    "breeze-fluent-cerulean|Breeze Fluent Cerulean|0,90,120|#005A78"
    "breeze-fluent-ocean-teal|Breeze Fluent Ocean Teal|3,92,84|#035C54"
    "breeze-fluent-sage-green|Breeze Fluent Sage Green|31,94,59|#1F5E3B"
    "breeze-fluent-forest-green|Breeze Fluent Forest Green|15,92,30|#0F5C1E"
    "breeze-fluent-amber-gold|Breeze Fluent Amber Gold|138,79,0|#8A4F00"
    "breeze-fluent-terracotta|Breeze Fluent Terracotta|143,50,30|#8F321E"
    "breeze-fluent-crimson-rose|Breeze Fluent Crimson Rose|140,29,41|#8C1D29"
    "breeze-fluent-magenta-plum|Breeze Fluent Magenta Plum|115,26,94|#731A5E"
    "breeze-fluent-orchid-purple|Breeze Fluent Orchid Purple|85,52,140|#55348C"
    "breeze-fluent-periwinkle|Breeze Fluent Periwinkle|59,75,140|#3B4B8C"
    "breeze-fluent-mica-slate|Breeze Fluent Mica Slate|50,58,69|#323A45"
    "breeze-fluent-graphite|Breeze Fluent Graphite|54,56,59|#36383B"
    "breeze-fluent-warm-taupe|Breeze Fluent Warm Taupe|74,67,62|#4A433E"
    "breeze-fluent-obsidian|Breeze Fluent Obsidian|28,30,33|#1C1E21"
    "breeze-fluent-cold-blue|Breeze Fluent Cold Blue|0,84,103|#005467"
  )

echo ">>> Generating Breeze Fluent Plasma 6 Styles (with Adaptive/Opaque support)..."

for ITEM in "${PALETTE[@]}"; do
    IFS="|" read -r THEME_ID THEME_NAME RGB_VAL HEX_VAL <<< "$ITEM"
    THEME_PATH="$BUILD_DIR/$THEME_ID"

    # Copy full base theme structure so Opacity (Opaque/Adaptive) stays unlocked
    cp -a "$SOURCE_THEME" "$THEME_PATH"
    rm -f "$THEME_PATH/metadata.json"

    cat << META > "$THEME_PATH/metadata.json"
{
    "KPackageStructure": "Plasma/Theme",
    "KPlugin": {
        "Authors": [
            {
                "Name": "$AUTHOR"
            }
        ],
        "Description": "Minimalist colored panel ($HEX_VAL) inspired by the Windows 10/11 palette for KDE Plasma 6, with Opaque and Adaptive transparency support.",
        "EnabledByDefault": true,
        "Id": "$THEME_ID",
        "License": "LGPL-2.1-or-later",
        "Name": "$THEME_NAME",
        "Version": "1.1"
    },
    "X-Plasma-API": "5.0"
}
META

    # Apply the accent color only to the Window section (panel/taskbar).
    # Colors:Complementary is used by the lock screen; its Breeze Dark default
    # is kept because the lock screen treats a Complementary background whose
    # brightest channel is > 0.5 (127) as a "light color scheme" and brightens
    # the wallpaper instead of dimming it.
    sed -i "/^\[Colors:Window\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$RGB_VAL/" "$THEME_PATH/colors"

    # Reproducible archive: fixed order, mtime and ownership, so rebuilding
    # without changing the palette produces byte-identical files.
    tar --sort=name --mtime='@0' --owner=0 --group=0 --numeric-owner \
        -czf "$DIST_DIR/${THEME_ID}.tar.gz" -C "$BUILD_DIR" "$THEME_ID"
    echo " [OK] Created: ${THEME_ID}.tar.gz ($HEX_VAL)"
done

# Clean up temporary build directory
rm -rf "$BUILD_DIR"

echo ""
echo "=================================================================="
echo "Done! All ${#PALETTE[@]} Breeze Fluent themes were packaged into: $DIST_DIR/"
echo "=================================================================="


