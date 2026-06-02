#!/usr/bin/env bash
set -euo pipefail

echo "Installing warp-tray..."

# Install Python deps
pip3 install --user --break-system-packages pystray Pillow 2>/dev/null || \
  pip3 install --user pystray Pillow

# Install Ayatana GI typelib
if ! python3 -c "import gi; gi.require_version('AyatanaAppIndicator3', '0.1'); from gi.repository import AyatanaAppIndicator3" 2>/dev/null; then
  mkdir -p "$HOME/.local/lib/girepository-1.0"
  TMPDIR=$(mktemp -d)
  cd "$TMPDIR"
  apt download gir1.2-ayatanaappindicator3-0.1 2>/dev/null
  dpkg-deb -x gir1.2-ayatanaappindicator3-0.1_*.deb "$TMPDIR/extract"
  cp "$TMPDIR/extract/usr/lib/x86_64-linux-gnu/girepository-1.0/AyatanaAppIndicator3-0.1.typelib" \
     "$HOME/.local/lib/girepository-1.0/"
  rm -rf "$TMPDIR"
fi

# Install script
cp warp-tray "$HOME/.local/bin/warp-tray"
chmod +x "$HOME/.local/bin/warp-tray"

# Install autostart
mkdir -p "$HOME/.config/autostart"
cp warp-tray.desktop "$HOME/.config/autostart/"

echo "Done. Launch with: env GI_TYPELIB_PATH=\$HOME/.local/lib/girepository-1.0 \$HOME/.local/bin/warp-tray"
