#!/usr/bin/env bash
# Symlink dotfiles from this repo into $HOME. Safe to run multiple times:
# - already-correct links are left alone
# - anything real in the way is backed up before being replaced
set -euo pipefail

# Repo root = the directory this script lives in.
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# What to link:  "<path in repo>::<path in home>"
links=(
  "tmux/.tmux.conf::$HOME/.tmux.conf"
  "fastfetch/config.jsonc::$HOME/.config/fastfetch/config.jsonc"
)

backup_dir="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

link() {
  local src="$DOTFILES_DIR/$1" dest="$2"

  if [ ! -e "$src" ]; then
    echo "skip:   source missing -> $src"
    return
  fi

  # Already pointing at the right place? Nothing to do.
  if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$(readlink -f "$src")" ]; then
    echo "ok:     $dest"
    return
  fi

  # Move anything currently in the way into a timestamped backup.
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$backup_dir"
    mv "$dest" "$backup_dir/"
    echo "backup: $dest -> $backup_dir/"
  fi

  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "link:   $dest -> $src"
}

for entry in "${links[@]}"; do
  link "${entry%%::*}" "${entry##*::}"
done

echo "done. (configs are symlinked — a later 'git pull' updates them in place.)"
