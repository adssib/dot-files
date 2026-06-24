# fastfetch

My fastfetch config — a tree-style system summary split into **software / desktop / hardware**
blocks, each with a colored header, `├ / └` connectors, and Nerd Font icons.

Lives at `~/.config/fastfetch/config.jsonc` (symlinked to this file). Run with `fastfetch`.

## What's in it

- Custom key→value separator (` -> `)
- Logo padding nudged down a touch (`top: 2`)
- Three grouped blocks:
  - **Software** (yellow): OS, kernel, packages, shell
  - **Desktop** (blue): WM, theme, GTK theme, icons, cursor, terminal
  - **Hardware** (green): host, CPU, GPU, disk, memory, swap, uptime, display
- A `colors` palette row at the bottom

## Requirements

- **A [Nerd Font](https://www.nerdfonts.com/)** in your terminal — the icons (`󰣇 󰻠 󰍛 …`) are
  Nerd Font glyphs. Without one they show up as boxes (▯).
- `fastfetch` installed — `sudo apt install fastfetch` where packaged; on distros that don't
  ship it (older Ubuntu/Debian) grab a release from the
  [fastfetch repo](https://github.com/fastfetch-cli/fastfetch) or build from source.

## Notes

- The distro is auto-detected; the `├󰣇 GNU/Arch-linux` label is just cosmetic text — rename it
  to match your machine.
- This is `.jsonc`, fastfetch's preferred config name (it also accepts `//` comments there).
