# dotfiles

My dotfiles — one folder per tool under `dotfiles/`, symlinked into `~`.

## What's inside
- **tmux** → [`dotfiles/tmux`](dotfiles/tmux) — terminal multiplexer config + plugins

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

To add a tool: drop its config under `dotfiles/<tool>/` and add a line to the `links` array in
[`install.sh`](install.sh).
