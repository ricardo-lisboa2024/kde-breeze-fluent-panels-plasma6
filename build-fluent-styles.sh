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

# High-contrast panel palette inspired by classic Windows 10 colors (ID | Display Name | RGB | HEX)
PALETTE=(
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
        "Description": "Minimalist colored panel ($HEX_VAL) inspired by the Windows 10 palette for KDE Plasma 6, with Opaque and Adaptive transparency support.",
        "EnabledByDefault": true,
        "Id": "$THEME_ID",
        "License": "LGPL-2.1-or-later",
        "Name": "$THEME_NAME",
        "Version": "1.1"
    },
    "X-Plasma-API": "5.0"
}
META

    # Apply color to both Window and Complementary sections for solid/opaque consistency
    sed -i "/^\[Colors:Window\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$RGB_VAL/" "$THEME_PATH/colors"
    sed -i "/^\[Colors:Complementary\]/,/^\[/ s/^BackgroundNormal=.*/BackgroundNormal=$RGB_VAL/" "$THEME_PATH/colors"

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


