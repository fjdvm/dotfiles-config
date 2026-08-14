[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![OS: Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux&logoColor=black)](https://www.linux.org/)
[![WM: i3](https://img.shields.io/badge/WM-i3-3c8cd4?logo=i3&logoColor=white)](https://i3wm.org/)
[![Editor: Neovim](https://img.shields.io/badge/Editor-Neovim-57A143?logo=neovim&logoColor=white)](https://neovim.io/)
[![Terminal: Alacritty](https://img.shields.io/badge/Terminal-Alacritty-F46D01?logo=alacritty&logoColor=white)](https://alacritty.org/)
[![Multiplexer: tmux](https://img.shields.io/badge/Multiplexer-tmux-1BB91F?logo=tmux&logoColor=white)](https://github.com/tmux/tmux)

---

# dotfiles

Personal configuration files for a Linux development environment built around i3, Neovim, tmux, and Alacritty. Designed for a keyboard-driven, distraction-free workflow with a Rose Pine color palette, high transparency (75% opacity), and ThePrimeagen-inspired aesthetics.

---

## Table of Contents

- [Overview](#overview)
- [Directory Structure](#directory-structure)
- [Components](#components)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Documentation](#documentation)
- [Credits](#credits)
- [License](#license)

---

## Overview

This repository contains the source configuration for a tightly integrated Linux desktop environment. Each component is configured to complement the others:

- **Alacritty** launches tmux automatically on startup with Rose Pine colors and 75% opacity
- **tmux** provides session and window management with vim-style keybindings
- **Neovim** integrates with tmux via `vim-tmux-navigator` for seamless pane navigation, uses Rose Pine colorscheme with full transparency
- **i3** manages workspaces and windows with minimal overhead, picom compositor for transparency and rounded corners

The color scheme (Rose Pine) is shared across Alacritty and Neovim. tmux uses Tokyo Night for its status bar. Fonts (Nerd Fonts) are shared across all components for visual consistency.

---

## Directory Structure

```
dotfiles/
├── src/
│   ├── alacritty/          # Terminal emulator
│   │   └── alacritty.toml
│   ├── i3/                 # Window manager + related services
│   │   ├── config
│   │   ├── install.sh
│   │   ├── lock.sh
│   │   ├── lightdm-gtk-greeter.conf
│   │   ├── scripts/
│   │   │   ├── capture-menu
│   │   │   └── power-menu
│   │   ├── dunst/
│   │   │   └── dunstrc
│   │   ├── i3status/
│   │   │   └── config
│   │   └── picom/
│   │       └── picom.conf
│   ├── nvim/               # Text editor
│   │   ├── init.lua
│   │   ├── lazyvim.json
│   │   └── lua/
│   │       ├── lsp.lua
│   │       ├── config/
│   │       │   ├── autocmds.lua
│   │       │   ├── filetypes.lua
│   │       │   ├── keymaps.lua
│   │       │   ├── lazy.lua
│   │       │   ├── options.lua
│   │       │   └── transparency.lua
│   │       └── plugins/
│   │           ├── autocomplete.lua
│   │           ├── autoformatter.lua
│   │           ├── bufferline.lua
│   │           ├── colorscheme.lua
│   │           ├── dashboard.lua
│   │           ├── flash.lua
│   │           ├── gitsigns.lua
│   │           ├── harpoon.lua
│   │           ├── indent-blankline.lua
│   │           ├── linting.lua
│   │           ├── lualine.lua
│   │           ├── markdown-preview.lua
│   │           ├── mason-lspconfig.lua
│   │           ├── neotree.lua
│   │           ├── notify.lua
│   │           ├── nvim-autopairs.lua
│   │           ├── supermaven.lua
│   │           ├── surround.lua
│   │           ├── telescope.lua
│   │           ├── toggleterm.lua
│   │           ├── treesitter.lua
│   │           ├── trouble.lua
│   │           ├── vim-tmux-navigator.lua
│   │           └── which-key.lua
│   ├── scripts/            # Utility scripts
│   │   └── tmux-sessionizer
│   ├── shell/              # Shell configuration
│   │   ├── .gitconfig
│   │   ├── .zshrc
│   │   └── starship.toml
│   └── tmux/               # Terminal multiplexer
│       └── .tmux.conf
├── .github/
│   └── workflows/
│       └── ci.yml
├── docs/                   # Extended documentation
│   ├── i3.md
│   ├── neovim.md
│   ├── tmux.md
│   ├── alacritty.md
│   └── credits.md
├── .gitignore
├── LICENSE
└── README.md
```

---

## Components

### Alacritty

GPU-accelerated terminal emulator configured with:

- Rose Pine color scheme (defined inline — no external theme import needed)
- Pure black background (`#000000`) with Rose Pine foreground colors
- FiraCode Nerd Font at 12pt
- Borderless window with 75% opacity (high transparency)
- Bright white block cursor
- Auto-launches tmux on startup (new session per window)
- Maximized startup mode with dynamic padding

### i3 Window Manager

Tiling window manager with a minimal 3-workspace setup:

- **Mod key**: Alt (Mod1)
- **Navigation**: Vim-style `h/j/k/l`
- **Launcher**: Rofi (`mod+d`)
- **Lock screen**: Blurred screenshot via i3lock (`mod+Shift+x`)
- **Capture menu**: Screenshot & screen recording via rofi (`mod+Shift+s`)
- **Power profiles**: Performance/balanced/power-saver switcher (`mod+Shift+p`)
- **Scratchpad**: Floating toggle window (`mod+minus` show/hide, `mod+Shift+minus` stash)
- **Gaps**: 8px inner, 4px outer
- **Notifications**: Dunst with Yaru-blue-dark styling
- **Status bar**: i3status with battery, Wi-Fi, CPU, memory, volume, date/time
- **Compositor**: Picom with fading, shadows, and transparency (optimized — no rounded corners for GPU efficiency)
- **Touchpad**: Tap-to-click and natural scrolling via xinput at startup
- **Screen sharing**: xdg-desktop-portal + PipeWire for browser-based screen share
- **Video playback**: mpv for instant recording review
- Includes `install.sh` for automated package installation on Ubuntu/Debian

### Neovim

Modern Lua-based configuration using lazy.nvim as the plugin manager:

- **Colorscheme**: Rose Pine (Moon variant, ThePrimeagen-style — bold keywords, no italics, full transparency)
- **termguicolors = true**: 24-bit RGB for rich Rose Pine colors
- **LSP support**: Lua, Python, TypeScript, Go, Rust, C/C++, C#, PHP, Django (filetype-scoped, only starts relevant servers)
- **AI completions**: Supermaven (inline ghost text, `Ctrl+l` to accept, toggleable with `:SupermavenToggle`)
- **Autocompletion**: blink.cmp with LuaSnip
- **Formatting**: conform.nvim with 3s timeout (Prettier, Black, gofmt, stylua, clang-format, rustfmt)
- **Linting**: nvim-lint (Ruff, golangci-lint)
- **File explorer**: Neo-tree (left panel, with tree expanders)
- **Fuzzy finder**: Telescope (files, grep, buffers, recent files, LSP symbols, diagnostics, git status)
- **Git integration**: gitsigns.nvim (sign column markers, hunk navigation/staging/reset, inline blame) + lualine branch/diff display
- **Navigation**: flash.nvim (jump to any visible character in 2 keystrokes), harpoon2 (pin files, instant switch with `<leader>1-5`)
- **Editing**: nvim-surround (change/add/delete surrounding quotes, brackets, tags)
- **Discoverability**: which-key.nvim (shows available keybinds on leader press)
- **Terminal**: ToggleTerm (vertical split)
- **tmux integration**: vim-tmux-navigator + custom send-to-pane keymaps
- **Clipboard**: Explicit `<leader>y`/`<leader>p` (avoids X11 hangs)
- **Swap/Undo**: Swap disabled, persistent undo enabled
- **Transparency**: Full transparency module — clears all backgrounds, adds custom cursor/visual/search/yank highlights with blend effects
- **Dashboard**: Custom ASCII art startup screen
- **Lualine**: Custom Rose Pine themed statusline with transparent backgrounds

### tmux

Terminal multiplexer configured for development workflows:

- **Prefix**: `C-f`
- **Pane navigation**: `Ctrl+h/j/k/l` (no prefix, vim-tmux-navigator — seamless with Neovim splits)
- **Pane navigation (alt)**: `Alt+h/j/k/l` (no prefix, direct tmux)
- **Splits**: `prefix + Ctrl+v` (side-by-side), `prefix + Ctrl+b` (top-bottom)
- **Window switching**: `Alt+q` / `Alt+w`
- **Session management**: `prefix + p` (sessionizer — fuzzy-find project, create/switch session), `prefix + s` (list sessions), `prefix + w` (tree view)
- **Theme**: Tokyo Night (matches the dark aesthetic)
- **Status bar**: Top position with session name, host, and date/time
- **Clipboard**: OSC 52 passthrough (`set-clipboard on`) for seamless system clipboard
- **Focus events**: Enabled for nvim autoread support
- **History**: 50,000 lines scrollback
- **Mouse**: Enabled for selection and scrolling
- **Vi mode**: Copy-mode with vi bindings and xclip integration

### Shell (zsh + Starship)

Minimal zsh configuration with oh-my-zsh and Starship prompt:

- **Prompt**: Starship with directory, git branch (red), git status, and language version indicators
- **Language modules**: Node.js (󰎙), Rust (󱘗), Go (󰟓), Python (), C (), .NET (󰪮) — only shown in relevant project directories
- **Aliases**: `lt` (lsd tree), `??` (GitHub Copilot suggest), `?!` (Copilot explain)
- **Git config**: Rebase on pull, auto-setup remote, diff3 merge conflicts, rerere, common aliases (`git st`, `git lg`, `git undo`, `git wip`)

### Scripts

- **tmux-sessionizer**: Fuzzy-find projects in `~/workspace/`, create or switch to a named tmux session per project. Bound to `prefix + p` in tmux.

---

## Prerequisites

| Dependency | Purpose |
|---|---|
| [i3-wm](https://i3wm.org/) | Window manager |
| [i3status](https://i3wm.org/i3status/) | Status bar |
| [i3lock](https://i3wm.org/i3lock/) | Screen locker |
| [picom](https://github.com/yshui/picom) | Compositor |
| [dunst](https://dunst-project.org/) | Notifications |
| [rofi](https://github.com/davatorium/rofi) | Application launcher |
| [feh](https://feh.finalrewind.org/) | Wallpaper |
| [flameshot](https://flameshot.org/) | Screenshots (interactive) |
| [scrot](https://github.com/resber/scrot) | Screenshots (capture-menu) |
| [mpv](https://mpv.io/) | Video playback (recording review) |
| [ffmpeg](https://ffmpeg.org/) (static) | Screen recording |
| [slop](https://github.com/naelstrof/slop) | Region selection (optional, for capture-menu) |
| [xdg-desktop-portal-gtk](https://github.com/flatpak/xdg-desktop-portal-gtk) | Screen sharing |
| [PipeWire](https://pipewire.org/) | Multimedia service (screen sharing) |
| [power-profiles-daemon](https://gitlab.freedesktop.org/upower/power-profiles-daemon) | Power profile switching |
| [Neovim](https://neovim.io/) >= 0.10 | Text editor |
| [tmux](https://github.com/tmux/tmux) >= 3.0 | Terminal multiplexer |
| [Alacritty](https://alacritty.org/) | Terminal emulator |
| [FiraCode Nerd Font](https://www.nerdfonts.com/) | Primary font |
| [CaskaydiaCove Nerd Font](https://www.nerdfonts.com/) | i3/bar font |
| [xclip](https://github.com/astrand/xclip) | Clipboard integration |
| [xinput](https://www.x.org/) | Touchpad configuration |
| [Node.js](https://nodejs.org/) | Markdown preview plugin |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder (tmux-sessionizer) |
| [Starship](https://starship.rs/) | Cross-shell prompt |
| [lsd](https://github.com/lsd-rs/lsd) | Modern ls replacement (optional) |

For a quick installation of i3-related packages on Ubuntu/Debian:

```bash
sudo bash src/i3/install.sh
```

---

## Installation

Clone the repository and create symbolic links to the appropriate locations:

```bash
git clone https://github.com/fjdvm/dotfiles-config.git ~/dotfiles
```

```bash
# Alacritty
mkdir -p ~/.config/alacritty
ln -sf ~/dotfiles/src/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml

# i3
ln -sf ~/dotfiles/src/i3/config ~/.config/i3/config
ln -sf ~/dotfiles/src/i3/lock.sh ~/.config/i3/lock.sh
ln -sf ~/dotfiles/src/i3/install.sh ~/.config/i3/install.sh
ln -sf ~/dotfiles/src/i3/scripts/capture-menu ~/.local/bin/capture-menu
ln -sf ~/dotfiles/src/i3/scripts/power-menu ~/.local/bin/power-menu
ln -sf ~/dotfiles/src/i3/i3status/config ~/.config/i3status/config
ln -sf ~/dotfiles/src/i3/picom/picom.conf ~/.config/picom/picom.conf
ln -sf ~/dotfiles/src/i3/dunst/dunstrc ~/.config/dunst/dunstrc

# Neovim
ln -sf ~/dotfiles/src/nvim/init.lua ~/.config/nvim/init.lua
ln -sf ~/dotfiles/src/nvim/lazyvim.json ~/.config/nvim/lazyvim.json
ln -sfn ~/dotfiles/src/nvim/lua ~/.config/nvim/lua

# tmux
ln -sf ~/dotfiles/src/tmux/.tmux.conf ~/.tmux.conf

# Shell
ln -sf ~/dotfiles/src/shell/.zshrc ~/.zshrc
ln -sf ~/dotfiles/src/shell/.gitconfig ~/.gitconfig
ln -sf ~/dotfiles/src/shell/starship.toml ~/.config/starship.toml

# Scripts
ln -sf ~/dotfiles/src/scripts/tmux-sessionizer ~/.local/bin/tmux-sessionizer
chmod +x ~/.local/bin/tmux-sessionizer
```

After linking, reload each tool:

```bash
# i3
# Press mod+Shift+r

# tmux
tmux source-file ~/.tmux.conf

# Neovim
# Restart nvim — lazy.nvim will auto-install plugins on first launch
```

---

## Documentation

Detailed per-component documentation is available in the [`docs/`](docs/) directory:

- [`docs/keybindings.md`](docs/keybindings.md) — **Complete keybindings reference** with quick reference card, organized by tool (i3, tmux, Neovim)
- [`docs/workflow.md`](docs/workflow.md) — **Workflow guide** explaining how all tools work together in daily development
- [`docs/i3.md`](docs/i3.md) — i3 keybindings, workspace layout, touchpad, capture menu, power profiles, screen sharing, and companion services
- [`docs/neovim.md`](docs/neovim.md) — Plugin list, LSP configuration, Rose Pine theme, and keybinding reference
- [`docs/tmux.md`](docs/tmux.md) — Session workflow, keybindings, and theme details
- [`docs/alacritty.md`](docs/alacritty.md) — Configuration options, Rose Pine palette, and transparency
- [`docs/credits.md`](docs/credits.md) — Tools, plugins, themes, and fonts used

---

## Credits

This configuration builds on the work of many open-source projects. See [`docs/credits.md`](docs/credits.md) for the full list of tools, plugins, themes, and fonts used.

---

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
