#!/usr/bin/env bash
# Installer for "Copy Text from Image" (ocr-textview)
# Tested on Ubuntu 24.04 / GNOME. Needs sudo once, to install packages.

set -e
cd "$(dirname "$0")"

echo "==> Installing dependencies (tesseract OCR, GTK Python bindings, clipboard tool)..."
sudo apt-get update -qq
sudo apt-get install -y tesseract-ocr python3-gi python3-gi-cairo gir1.2-gtk-3.0 wl-clipboard

echo "==> Installing the app to ~/.local/bin ..."
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications"
install -m 755 ocr-textview "$HOME/.local/bin/ocr-textview"

echo "==> Registering 'Copy Text from Image' in the applications menu / Open With list..."
sed "s|__BIN__|$HOME/.local/bin/ocr-textview|" ocr-textview.desktop \
    > "$HOME/.local/share/applications/ocr-textview.desktop"
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

echo
echo "Done! Right-click any image -> Open With -> 'Copy Text from Image'"
echo "or run:  ocr-textview <image.png>"
