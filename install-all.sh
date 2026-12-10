#!/usr/bin/env bash
# SPDX-License-Identifier: LGPL-2.1-or-later
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# ==============================================================================
# Install All Breeze Fluent Panel Styles for KDE Plasma 6
# ==============================================================================

DEST_DIR="$HOME/.local/share/plasma/desktoptheme"
DIST_DIR="./dist"

# Build the packages first if dist/ does not exist or is empty
if [[ ! -d "$DIST_DIR" ]] || ! compgen -G "$DIST_DIR/*.tar.gz" >/dev/null; then
    echo ">>> Packages not found in $DIST_DIR. Running build-fluent-styles.sh first..."
    chmod +x ./build-fluent-styles.sh
    ./build-fluent-styles.sh
fi

echo ""
echo ">>> Installing all Breeze Fluent Panel Styles into $DEST_DIR..."
mkdir -p "$DEST_DIR"

installed=0
for ARCHIVE in "$DIST_DIR"/*.tar.gz; do
    THEME_NAME=$(basename "$ARCHIVE" .tar.gz)
    rm -rf "${DEST_DIR:?}/${THEME_NAME:?}"
    tar -xzf "$ARCHIVE" -C "$DEST_DIR"
    echo " [INSTALLED] $THEME_NAME"
    installed=$((installed + 1))
done

echo ""
echo ">>> Refreshing KDE Plasma 6 cache..."
if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kbuildsycoca6 --noincremental
else
    echo " [SKIP] kbuildsycoca6 not found; log out and back in to refresh the style list"
fi
rm -f "$HOME/.cache/plasma-svgelements-"* "$HOME/.cache/plasma_theme_"*

echo "=================================================================="
printf 'Success! %d Breeze Fluent panel styles are now installed.\n' "$installed"
echo "Open: System Settings > Colors & Themes > Plasma Style"
echo "and pick any 'Breeze Fluent' theme from the list!"
echo "=================================================================="
