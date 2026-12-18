#!/usr/bin/env bash
# Sets up Torlink on Linux: installs Node 22+ if needed and adds an app-menu entry.
set -e
have_node() { command -v node >/dev/null 2>&1 && [ "$(node -p 'process.versions.node.split(".")[0]')" -ge 22 ]; }

if ! have_node; then
  echo "Installing Node.js (needs your password)..."
  if command -v pacman >/dev/null; then sudo pacman -S --needed --noconfirm nodejs npm
  elif command -v dnf >/dev/null; then sudo dnf install -y nodejs npm
  elif command -v apt-get >/dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
    sudo apt-get install -y nodejs
  else echo "Unknown distro: install Node 22+ from https://nodejs.org then re-run."; exit 1; fi
fi
have_node || { echo "Node 22+ still missing; install it from https://nodejs.org"; exit 1; }

mkdir -p "$HOME/.local/share/applications"
cat > "$HOME/.local/share/applications/torlink.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Torlink
Comment=Find and download torrents
Exec=sh -c 'npx --yes torlnk@latest || npx --yes --prefer-offline torlnk; read -p "Press Enter to close"'
Terminal=true
Categories=Network;
DESK
echo "Done. Find 'Torlink' in your app menu, or run: npx torlnk"
