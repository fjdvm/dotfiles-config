[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![OS: Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux&logoColor=black)](https://www.linux.org/)
[![WM: i3](https://img.shields.io/badge/WM-i3-3c8cd4?logo=i3&logoColor=white)](https://i3wm.org/)
[![Editor: Neovim](https://img.shields.io/badge/Editor-Neovim-57A143?logo=neovim&logoColor=white)](https://neovim.io/)
[![Terminal: Alacritty](https://img.shields.io/badge/Terminal-Alacritty-F46D01?logo=alacritty&logoColor=white)](https://alacritty.org/)
[![Multiplexer: tmux](https://img.shields.io/badge/Multiplexer-tmux-1BB91F?logo=tmux&logoColor=white)](https://github.com/tmux/tmux)

---

# dotfiles

Personal configuration files for a Linux development environment built around i3, Neovim, tmux, and Alacritty. Designed for a keyboard-driven, distraction-free workflow with a cohesive Tokyo Night color palette across all tools.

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

- **Alacritty** launches tmux automatically on startup
- **tmux** provides session and window management with vim-style keybindings
- **Neovim** integrates with tmux via `vim-tmux-navigator` for seamless pane navigation
- **i3** manages workspaces and windows with minimal overhead

The color scheme (Tokyo Night) and font (Nerd Fonts) are shared across all components for visual consistency.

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
│   │   │   └── capture-menu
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
│   │           ├── dashboard.lua
│   │           ├── indent-blankline.lua
│   │           ├── linting.lua
│   │           ├── lualine.lua
│   │           ├── markdown-preview.lua
│   │           ├── mason-lspconfig.lua
│   │           ├── neotree.lua
│   │           ├── notify.lua
│   │           ├── nvim-autopairs.lua
│   │           ├── supermaven.lua
│   │           ├── telescope.lua
│   │           ├── toggleterm.lua
│   │           ├── treesitter.lua
│   │           ├── trouble.lua
│   │           └── vim-tmux-navigator.lua
│   └── tmux/               # Terminal multiplexer
│       └── .tmux.conf
├── .github/
│   └── workflows/
│       └── ci.yml
├── docs/                   # Extended documentation
│   ├── i3.md
│   ├── neovim.md
│   ├── tmux.md
│   └── alacritty.md
├── .gitignore
├── LICENSE
└── README.md
```

---

## Components

### Alacritty

GPU-accelerated terminal emulator configured with:

- Tokyo Night color scheme (imported from alacritty-themes)
- FiraCode Nerd Font at 12pt
- Borderless window with 85% opacity
- Auto-launches tmux on startup (new session per window)
- Maximized startup mode with dynamic padding

### i3 Window Manager

Tiling window manager with a minimal 3-workspace setup:

- **Mod key**: Alt (Mod1)
- **Navigation**: Vim-style `h/j/k/l`
- **Launcher**: Rofi (`mod+d`)
- **Lock screen**: Blurred screenshot via i3lock (`mod+Shift+x`)
- **Capture menu**: Screenshot & screen recording via rofi (`mod+Shift+s`)
- **Gaps**: 8px inner, 4px outer with rounded corners (picom)
- **Notifications**: Dunst with Yaru-blue-dark styling
- **Status bar**: i3status with battery, Wi-Fi, CPU, memory, volume, date/time
- **Compositor**: Picom with fading, shadows, and transparency
- **Video playback**: mpv for instant recording review
- Includes `install.sh` for automated package installation on Ubuntu/Debian

### Neovim

Modern Lua-based configuration using lazy.nvim as the plugin manager:

- **LSP support**: Lua, Python, TypeScript, Go, Rust, C/C++, C#, PHP, Django (filetype-scoped, only starts relevant servers)
- **AI completions**: Supermaven (inline ghost text, toggleable with `:SupermavenToggle`)
- **Autocompletion**: blink.cmp with LuaSnip
- **Formatting**: conform.nvim with 3s timeout (Prettier, Black, gofmt, stylua, clang-format, rustfmt)
- **Linting**: nvim-lint (Ruff, golangci-lint)
- **File explorer**: Neo-tree (left panel)
- **Fuzzy finder**: Telescope
- **Git integration**: lualine branch/diff display
- **Terminal**: ToggleTerm (vertical split)
- **tmux integration**: vim-tmux-navigator + custom send-to-pane keymaps
- **Clipboard**: Explicit `<leader>y`/`<leader>p` (avoids X11 hangs)
- **Swap/Undo**: Swap disabled, persistent undo enabled
- **Transparency**: Background cleared for terminal opacity passthrough
- **Dashboard**: Custom ASCII art startup screen

### tmux

Terminal multiplexer configured for development workflows:

- **Prefix**: `C-f`
- **Pane navigation**: `Ctrl+h/j/k/l` (no prefix, vim-tmux-navigator — seamless with Neovim splits)
- **Pane navigation (alt)**: `Alt+h/j/k/l` (no prefix, direct tmux)
- **Splits**: `prefix + Ctrl+v` (side-by-side), `prefix + Ctrl+b` (top-bottom)
- **Window switching**: `Alt+q` / `Alt+w`
- **Theme**: Tokyo Night (matches Alacritty and Neovim)
- **Status bar**: Top position with session name, host, and date/time
- **Auto-destroy**: Sessions destroyed when terminal closes
- **Mouse**: Enabled for selection and scrolling
- **Vi mode**: Copy-mode with vi bindings and xclip integration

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
| [flameshot](https://flameshot.org/) | Screenshots |
| [scrot](https://github.com/resber/scrot) | Screenshots (capture-menu) |
| [mpv](https://mpv.io/) | Video playback (recording review) |
| [ffmpeg](https://ffmpeg.org/) (static) | Screen recording |
| [Neovim](https://neovim.io/) >= 0.10 | Text editor |
| [tmux](https://github.com/tmux/tmux) >= 3.0 | Terminal multiplexer |
| [Alacritty](https://alacritty.org/) | Terminal emulator |
| [FiraCode Nerd Font](https://www.nerdfonts.com/) | Primary font |
| [CaskaydiaCove Nerd Font](https://www.nerdfonts.com/) | i3/bar font |
| [xclip](https://github.com/astrand/xclip) | Clipboard integration |
| [Node.js](https://nodejs.org/) | Markdown preview plugin |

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
ln -sf ~/dotfiles/src/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml

# i3
ln -sf ~/dotfiles/src/i3/config ~/.config/i3/config
ln -sf ~/dotfiles/src/i3/lock.sh ~/.config/i3/lock.sh
ln -sf ~/dotfiles/src/i3/install.sh ~/.config/i3/install.sh
ln -sf ~/dotfiles/src/i3/scripts/capture-menu ~/.local/bin/capture-menu
ln -sf ~/dotfiles/src/i3/i3status/config ~/.config/i3status/config
ln -sf ~/dotfiles/src/i3/picom/picom.conf ~/.config/picom/picom.conf
ln -sf ~/dotfiles/src/i3/dunst/dunstrc ~/.config/dunst/dunstrc

# Neovim
ln -sf ~/dotfiles/src/nvim/init.lua ~/.config/nvim/init.lua
ln -sf ~/dotfiles/src/nvim/lazyvim.json ~/.config/nvim/lazyvim.json
ln -sfn ~/dotfiles/src/nvim/lua ~/.config/nvim/lua

# tmux
ln -sf ~/dotfiles/src/tmux/.tmux.conf ~/.tmux.conf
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

- [`docs/i3.md`](docs/i3.md) — i3 keybindings, workspace layout, and companion services
- [`docs/neovim.md`](docs/neovim.md) — Plugin list, LSP configuration, and keybinding reference
- [`docs/tmux.md`](docs/tmux.md) — Session workflow, keybindings, and theme details
- [`docs/alacritty.md`](docs/alacritty.md) — Configuration options and theming

---

## Credits

This configuration builds on the work of many open-source projects:

### Core Tools

- [i3](https://i3wm.org/) — Tiling window manager
- [Neovim](https://neovim.io/) — Hyperextensible text editor
- [tmux](https://github.com/tmux/tmux) — Terminal multiplexer
- [Alacritty](https://alacritty.org/) — GPU-accelerated terminal emulator
- [picom](https://github.com/yshui/picom) — Compositor for X11
- [dunst](https://dunst-project.org/) — Lightweight notification daemon
- [rofi](https://github.com/davatorium/rofi) — Application launcher

### Neovim Plugins

- [folke/lazy.nvim](https://github.com/folke/lazy.nvim) — Plugin manager
- [neovim/nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) — LSP configurations
- [mason-org/mason.nvim](https://github.com/mason-org/mason.nvim) — LSP/tool installer
- [saghen/blink.cmp](https://github.com/saghen/blink.cmp) — Autocompletion
- [L3MON4D3/LuaSnip](https://github.com/L3MON4D3/LuaSnip) — Snippet engine
- [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) — Fuzzy finder
- [nvim-neo-tree/neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) — File explorer
- [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) — Syntax highlighting
- [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) — Statusline
- [akinsho/bufferline.nvim](https://github.com/akinsho/bufferline.nvim) — Buffer tabs
- [akinsho/toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) — Terminal integration
- [stevearc/conform.nvim](https://github.com/stevearc/conform.nvim) — Formatter
- [mfussenegger/nvim-lint](https://github.com/mfussenegger/nvim-lint) — Linter
- [folke/trouble.nvim](https://github.com/folke/trouble.nvim) — Diagnostics list
- [christoomey/vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) — Seamless tmux/vim navigation
- [supermaven-inc/supermaven-nvim](https://github.com/supermaven-inc/supermaven-nvim) — AI completions
- [rcarriga/nvim-notify](https://github.com/rcarriga/nvim-notify) — Notification UI
- [nvimdev/dashboard-nvim](https://github.com/nvimdev/dashboard-nvim) — Startup dashboard
- [iamcco/markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim) — Markdown preview
- [windwp/nvim-autopairs](https://github.com/windwp/nvim-autopairs) — Auto-close brackets
- [lukas-reineke/indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) — Indentation guides

### Themes & Fonts

- [Tokyo Night](https://github.com/enkia/tokyo-night-vscode-theme) — Color scheme
- [alacritty-theme](https://github.com/alacritty/alacritty-theme) — Alacritty theme collection
- [FiraCode Nerd Font](https://github.com/ryanoasis/nerd-fonts) — Primary monospace font
- [CaskaydiaCove Nerd Font](https://github.com/ryanoasis/nerd-fonts) — Bar font

---

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
