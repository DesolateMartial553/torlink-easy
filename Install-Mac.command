#!/bin/bash
# Double-click me to set up Torlink on a Mac.
cd "$(dirname "$0")" || exit 1
echo; echo " Setting up Torlink. This takes a minute or two..."; echo

have_node() { command -v node >/dev/null 2>&1 && [ "$(node -p 'process.versions.node.split(".")[0]')" -ge 22 ]; }

if ! have_node; then
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv)"; done
  if command -v brew >/dev/null 2>&1; then
    echo " Installing Node.js with Homebrew..."
    brew install node
  fi
fi

if ! have_node; then
  echo
  echo " I could not install Node.js automatically."
  echo " Your web browser is opening nodejs.org: download the big green LTS button,"
  echo " install it, then double-click this file again."
  open https://nodejs.org
  read -n 1 -s -r -p " Press any key to close."
  exit 1
fi

# Desktop launcher
cat > "$HOME/Desktop/Torlink.command" <<'LAUNCH'
#!/bin/bash
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin"
cd "$HOME"
npx --yes torlnk@latest || npx --yes --prefer-offline torlnk || { echo; echo " Torlink could not start. Check your internet and try again."; read -n 1 -s -r -p " Press any key."; }
LAUNCH
chmod +x "$HOME/Desktop/Torlink.command"

echo; echo " All done! There is now a Torlink icon on your Desktop."
echo " (First time only: if macOS complains, right-click it and choose Open.)"
sleep 2
exec "$HOME/Desktop/Torlink.command"
