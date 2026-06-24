#!/usr/bin/env bash
# Install a Nerd Font (needed for the tmux / fastfetch icons).
#
#   ./install-fonts.sh                 # default: CascadiaCode  -> "CaskaydiaCove Nerd Font"
#   ./install-fonts.sh JetBrainsMono   # or any Nerd Fonts release name (FiraCode, Hack, Meslo, ...)
#
# Linux: installs to ~/.local/share/fonts and refreshes the cache.
# WSL:   fonts are a Windows setting, so it drops the zip in your Windows Downloads
#        and prints the steps (install the .ttf, then pick the font in Windows Terminal).
set -euo pipefail

FONT="${1:-CascadiaCode}"
URL="https://github.com/ryanoasis/nerd-fonts/releases/latest/download/${FONT}.zip"

command -v curl >/dev/null || { echo "missing: curl"; exit 1; }

is_wsl() { grep -qiE '(microsoft|wsl)' /proc/version 2>/dev/null; }

if is_wsl; then
  echo "WSL detected — the terminal font lives on the Windows side, not in Linux."

  # Try to drop the zip straight into the Windows Downloads folder for convenience.
  winhome=""
  if command -v cmd.exe >/dev/null 2>&1; then
    wp="$(cmd.exe /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r' || true)"
    [ -n "$wp" ] && winhome="$(wslpath "$wp" 2>/dev/null || true)"
  fi

  if [ -n "$winhome" ] && [ -d "$winhome/Downloads" ]; then
    echo "Downloading ${FONT} Nerd Font to your Windows Downloads..."
    curl -fsSL "$URL" -o "$winhome/Downloads/${FONT}-NerdFont.zip"
    echo "  saved: $winhome/Downloads/${FONT}-NerdFont.zip"
  else
    echo "Download it on Windows:  $URL"
  fi

  cat <<EOF

Then, on Windows:
  1) Unzip the file, select the .ttf files, right-click -> Install.
  2) Windows Terminal -> Settings -> your profile -> Appearance -> Font face
     -> "${FONT} Nerd Font"  (CascadiaCode shows up as "CaskaydiaCove Nerd Font").
EOF
  exit 0
fi

# --- Native Linux ---
command -v unzip    >/dev/null || { echo "missing: unzip (e.g. sudo apt install unzip)"; exit 1; }
command -v fc-cache >/dev/null || { echo "missing: fc-cache (e.g. sudo apt install fontconfig)"; exit 1; }

dest="$HOME/.local/share/fonts"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "Downloading ${FONT} Nerd Font..."
curl -fsSL "$URL" -o "$tmp/font.zip"
mkdir -p "$dest"
unzip -o -q "$tmp/font.zip" -d "$dest" -x "*.md" "*.txt" "LICENSE*"
echo "Rebuilding font cache..."
fc-cache -f "$dest" >/dev/null
echo "Done. Installed ${FONT} Nerd Font -> $dest"
echo "Set your terminal font to '${FONT} Nerd Font'."
