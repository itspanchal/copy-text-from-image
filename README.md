# Copy Text from Image 🖼️→📋

Ever received a screenshot and needed to copy **just two lines** out of it?
This little Linux app makes the text inside any image **selectable, like real
text**. Open a screenshot, drag your mouse over the words you want — they
highlight like a normal text selection — and the moment you release the mouse,
exactly that text is on your clipboard. Press `Ctrl+V` anywhere.

No cloud, no account — everything runs locally using [Tesseract OCR](https://github.com/tesseract-ocr/tesseract).

## How it works

1. Open an image with the app (right-click → *Open With* → **Copy Text from Image**).
2. It runs Tesseract in TSV mode to get every word **and its exact position** in the image.
3. The image is shown in a window; your cursor becomes an I-beam over text.
4. Drag over the words you want. Words are selected in natural reading order,
   so a selection can span multiple lines — line breaks are preserved.
5. Release the mouse → the selected text is copied to the clipboard automatically.
   The header bar shows a preview of what was copied.

## Requirements

- Linux with GNOME (built for Ubuntu 24.04 on Wayland; works on X11 too)
- `tesseract-ocr`, `python3-gi`, `python3-gi-cairo`, `gir1.2-gtk-3.0`, `wl-clipboard`
  (the install script installs all of these)

## Install

```bash
git clone https://github.com/itspanchal/copy-text-from-image.git
cd copy-text-from-image
./install.sh
```

That's it. The app now appears in your applications menu and in the
right-click *Open With* list for every image.

### Manual install (if you prefer to see every step)

```bash
sudo apt install tesseract-ocr python3-gi python3-gi-cairo gir1.2-gtk-3.0 wl-clipboard
install -m 755 ocr-textview ~/.local/bin/ocr-textview
sed "s|__BIN__|$HOME/.local/bin/ocr-textview|" ocr-textview.desktop \
    > ~/.local/share/applications/ocr-textview.desktop
update-desktop-database ~/.local/share/applications
```

## Usage

| Action | Result |
|---|---|
| Drag over words | Select them (multi-line works); auto-copies on release |
| Click on a single word | Copies that word |
| `Ctrl+A` or **Copy All** button | Select & copy all text in the image |
| `Ctrl+C` | Copy the current selection again |
| `Esc` | Clear selection (press again to quit) |
| `Ctrl+Q` | Quit |

You can also launch it from a terminal:

```bash
ocr-textview screenshot.png     # open a specific image
ocr-textview                    # opens a file picker
ocr-textview --dump image.png   # print all detected text to stdout (no GUI)
```

## Other languages

English is the default. For other languages, install the Tesseract language
pack and set an environment variable, e.g. for Hindi + English:

```bash
sudo apt install tesseract-ocr-hin
OCR_TEXTVIEW_LANGS=eng+hin ocr-textview screenshot.png
```

## Troubleshooting

- **"No text found in this image"** — the text may be too small or low-contrast.
  Try a larger/sharper screenshot; OCR quality depends on image quality.
- **`ModuleNotFoundError: No module named 'gi'`** — you're running it with a
  Python from a virtualenv/conda. The script pins `/usr/bin/python3` in its
  shebang, so run it directly (`ocr-textview`), not via `python3 ocr-textview`.
- **Clipboard empty after closing the app (X11)** — on X11 without a clipboard
  manager the clipboard can be lost when an app exits. On Wayland/GNOME this
  is handled by `wl-copy`, which persists.

## Uninstall

```bash
rm ~/.local/bin/ocr-textview ~/.local/share/applications/ocr-textview.desktop
```

## Related project

If you want to OCR text **directly from the screen** (no saved file needed),
check out the companion repo:
[screenshot-ocr-shortcut](https://github.com/itspanchal/screenshot-ocr-shortcut) —
keyboard shortcuts that OCR a screen region or your latest screenshot straight
to the clipboard.

## License

MIT
