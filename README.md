# warp-tray

System tray AppIndicator for Cloudflare WARP. Shows connection status and toggles on click.

## Requirements

- `warp-cli` (installed with Cloudflare WARP)
- Python 3
- `pystray` and `Pillow` (installed automatically)

## Install

```bash
chmod +x install.sh && ./install.sh
```

Log out and back in, or launch manually:

```bash
env GI_TYPELIB_PATH=$HOME/.local/lib/girepository-1.0 $HOME/.local/bin/warp-tray
```

## Files

- `warp-tray` — Python AppIndicator script
- `warp-tray.desktop` — autostart entry
- `install.sh` — one-shot install
