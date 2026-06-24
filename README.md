# dotfiles

My dotfiles — one folder per tool, symlinked into `~`.

## What's inside
- **tmux** → [`tmux`](tmux) — terminal multiplexer config + plugins
- **fastfetch** → [`fastfetch`](fastfetch) — system-info screen (needs a Nerd Font)

## Install
Clone, then run the script — it symlinks everything into `~` and backs up anything it would
overwrite. Safe to re-run.
```sh
git clone https://github.com/adssib/dot-files.git ~/git-repos/dot-files
cd ~/git-repos/dot-files
./install.sh
```

Because the configs are **symlinked**, a later `git pull` updates them in place — no copying.
(For tmux, hit `prefix + r` to reload after pulling.)

To add a tool: drop its config under `<tool>/` and add a line to the `links` array in
[`install.sh`](install.sh).

## Fonts
The tmux / fastfetch icons need a **Nerd Font**:
```sh
./install-fonts.sh                 # default: CascadiaCode (CaskaydiaCove Nerd Font)
./install-fonts.sh JetBrainsMono   # or any Nerd Fonts release name
```
- **Linux:** installs to `~/.local/share/fonts` + refreshes the cache.
- **WSL:** fonts are a Windows setting — the script drops the zip in your Windows Downloads and
  prints the steps (install the `.ttf`, then set the font in Windows Terminal).

## Scripts
- [`install.sh`](install.sh) — symlinks configs into `~`
- [`install-fonts.sh`](install-fonts.sh) — installs a Nerd Font
