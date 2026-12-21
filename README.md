<p align="center"><img src="assets/AppIcon-1024.png" width="160" alt="CopyCats icon"></p>

<h1 align="center">CopyCats</h1>
<p align="center">Ultra-light clipboard history for the macOS menu bar. Written in Rust, native AppKit, no webview.</p>

## Features

- **⌘⇧C** (or click the cat in the menu bar) slides in a glass panel from the right edge.
- Keeps your **last 10 copies**: text, images and files. Copy #11 and the oldest one is dropped.
- **Drag** any entry out of the panel and drop it wherever you want to paste it.
- Or press **Copy** (or the keys **1–9, 0**), then paste with ⌘V. Your current app keeps focus.
- **Esc** or a click anywhere else closes the panel.

## Privacy

- No network code, no analytics, no accounts.
- Clipboard entries marked as secret by password managers ([nspasteboard.org](http://nspasteboard.org) types) are never stored.
- Text history lives in memory only. Images are cached in `~/Library/Caches/app.copycats.menubar` (to keep RAM low) and that folder is wiped on launch, on **Clear** and on **Quit**.

## Install

Requires macOS 11 or later.

```bash
git clone https://github.com/jorgemtezdelosreyes/CopyCats.git
cd CopyCats
./install.sh
```

The installer installs Apple's Command Line Tools and Rust if they're missing, builds the app, puts it in `/Applications`, sets it to start at login and opens it.

To uninstall:

```bash
./uninstall.sh
```

## Notes

- ⌘⇧C is also used by some apps (Chrome: Inspect element, Finder: Computer). While CopyCats runs, the shortcut belongs to CopyCats.
- When a copy contains both text and a picture of it (Excel, Word), CopyCats keeps the text.

## Español

CopyCats guarda tus últimas 10 copias (texto, imágenes y archivos) en la barra de menú de macOS. Pulsa **⌘⇧C** para abrir el panel, arrastra cualquier elemento a donde quieras pegarlo o pulsa **Copy**. Para instalarlo: `git clone`, `cd CopyCats` y `./install.sh`.

## License

[MIT](LICENSE)
