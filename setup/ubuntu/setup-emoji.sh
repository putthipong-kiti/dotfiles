#!/usr/bin/env bash
# Enable system-wide emoji support on Ubuntu via Noto Color Emoji.
# Run once per machine: bash setup/ubuntu/setup-emoji.sh

set -euo pipefail

echo "Installing fonts-noto-color-emoji…"
sudo apt-get update
sudo apt-get install -y fonts-noto-color-emoji

CONF_DIR="$HOME/.config/fontconfig/conf.d"
CONF_FILE="$CONF_DIR/01-emoji.conf"
mkdir -p "$CONF_DIR"

cat > "$CONF_FILE" <<'EOF'
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
  <alias>
    <family>serif</family>
    <prefer><family>Noto Color Emoji</family></prefer>
  </alias>
  <alias>
    <family>sans-serif</family>
    <prefer><family>Noto Color Emoji</family></prefer>
  </alias>
  <alias>
    <family>monospace</family>
    <prefer><family>Noto Color Emoji</family></prefer>
  </alias>
</fontconfig>
EOF

echo "Refreshing font cache…"
sudo fc-cache -f -v >/dev/null

echo "Done. Restart your apps to pick up the new fonts."
echo "Test at: https://getemoji.com/"
