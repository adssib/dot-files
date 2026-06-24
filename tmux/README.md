# tmux

My tmux setup: vim-style, mostly **prefix-free** pane control, system-clipboard copy, and
sessions that survive reboots. Lives at `~/.tmux.conf` (symlinked to this file).

## What's added

**Quality-of-life**
- Mouse support on
- `tmux-256color` terminal (truecolor + italics)
- Snappier input (`escape-time 10`, `repeat-time 300`)
- `prefix + r` reloads the config

**Vim-style pane control (no prefix needed)**
- Split: `Ctrl+h` (left/right), `Ctrl+v` (top/bottom)
- Move: `Alt+h/j/k/l`
- Resize (by 3): `Alt+Shift+H/J/K/L`

**Plugins (via [TPM](https://github.com/tmux-plugins/tpm))**
- `tmux-sensible` — sane baseline defaults
- `tmux-resurrect` — save/restore sessions (incl. pane contents + vim/nvim sessions)
- `tmux-continuum` — auto-save every 15 min, **auto-restore on start**
- `tmux-yank` — copy to the system clipboard
- `tmux-prefix-highlight` — status-bar indicator when the prefix is active

**Clipboard (WSL)**
- `y` in copy-mode pipes the selection to the Windows clipboard via `clip.exe`

## Difference vs default tmux

| | Default tmux | This config |
|---|---|---|
| Prefix | `Ctrl+b` | `Ctrl+b` *(unchanged)* |
| Split left/right | `prefix %` | **`Ctrl+h`** (no prefix) |
| Split top/bottom | `prefix "` | **`Ctrl+v`** (no prefix) |
| Move between panes | `prefix ←↑↓→` | **`Alt+h/j/k/l`** (no prefix) |
| Resize panes | `prefix Ctrl+←↑↓→` | **`Alt+Shift+H/J/K/L`** (by 3) |
| Reload config | none (manual) | **`prefix r`** |
| Mouse | off | **on** |
| Colors | `screen-256color` | **`tmux-256color`** |
| `escape-time` | 500 ms | **10 ms** |
| Copy target | tmux buffer only | **system clipboard** (`clip.exe` / tmux-yank) |
| Sessions after reboot | lost | **auto-restored** (resurrect + continuum) |
| Prefix feedback | none | **status-bar highlight** |

The big idea: the panes you touch constantly (split / move / resize) are bound **without the
prefix**, so day-to-day driving feels like a tiling WM instead of `Ctrl+b`-then-key.

## Quick study guide

> **Prefix = `Ctrl+b`.** "`prefix r`" = press `Ctrl+b`, release, then `r`.

**Daily cheat sheet**
```
Splits     Ctrl+h  side-by-side     Ctrl+v  stacked
Move       Alt+h / Alt+j / Alt+k / Alt+l
Resize     Alt+Shift+H/J/K/L   (3 cells at a time)
Reload     prefix r
Windows    prefix c (new)   prefix n / prefix p (next/prev)
Detach     prefix d         reattach:  tmux attach
Copy mode  prefix [   →  move with hjkl  →  v select  →  y copy (to clipboard)
```

**Plugins (TPM)** — first time on a new machine:
```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
# start tmux, then:
#   prefix + I   install plugins
#   prefix + U   update plugins
#   prefix + Alt + u   remove plugins no longer listed
```

**Sessions** — you basically never lose your layout:
- `tmux-continuum` auto-saves every 15 min and **auto-restores on tmux start** (after a reboot, your windows/panes come back).
- Manual control via `tmux-resurrect`: `prefix + Ctrl+s` save · `prefix + Ctrl+r` restore.

**Caveats**
- `Ctrl+h` is also "backspace" in some terminals/apps — bound with no prefix here, so inside
  tmux it splits a pane. Rebind if it ever clashes.
- The `clip.exe` copy binding is WSL-specific; on native Linux/macOS, `tmux-yank` handles the
  system clipboard for you.
