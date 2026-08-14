# Keybindings Reference

> **Mod key:** `Alt` (i3) · **Prefix:** `C-f` (tmux) · **Leader:** `Space` (nvim)

---

## Quick Reference Card

| Keybind | Action | Context |
|---------|--------|---------|
| `Alt+Return` | Open terminal | i3 |
| `Alt+d` | App launcher (rofi) | i3 |
| `Alt+1/2/3` | Switch workspace | i3 |
| `Alt+Shift+q` | Close window | i3 |
| `C-f c` | New tmux window | tmux |
| `C-f C-v` | Split pane vertical | tmux |
| `C-f C-b` | Split pane horizontal | tmux |
| `Alt+q / Alt+w` | Prev/next tmux window | tmux (no prefix) |
| `Alt+h/j/k/l` | Switch tmux pane | tmux (no prefix) |
| `Space ff` | Find files | nvim |
| `Space fg` | Live grep | nvim |
| `Space la` | Code action | nvim |
| `Space lr` | Rename symbol | nvim |
| `gd` | Go to definition | nvim |
| `s` | Flash jump | nvim |
| `Space ha` | Harpoon add file | nvim |
| `Space 1-5` | Harpoon file 1-5 | nvim |
| `C-\` | Toggle terminal | nvim |
| `Space y` | Yank to clipboard | nvim |

---

## i3 Window Manager

> Mod key = `Alt` (Mod1)

### General

| Keybind | Action |
|---------|--------|
| `Alt+Return` | Launch terminal (Alacritty) |
| `Alt+d` | Open rofi app launcher |
| `Alt+Shift+q` | Kill focused window |
| `Alt+Shift+x` | Lock screen |
| `Print` | Screenshot (flameshot) |
| `Alt+Shift+s` | Capture/screen recording menu |
| `Alt+Shift+p` | Power profile switcher |

### Focus & Movement

| Keybind | Action |
|---------|--------|
| `Alt+h/j/k/l` | Focus left/down/up/right |
| `Alt+Shift+h/j/k/l` | Move window left/down/up/right |
| `Alt+a` | Focus parent container |

### Layout

| Keybind | Action |
|---------|--------|
| `Alt+b` | Split horizontally |
| `Alt+v` | Split vertically |
| `Alt+s` | Stacking layout |
| `Alt+t` | Tabbed layout |
| `Alt+e` | Toggle split layout |
| `Alt+f` | Toggle fullscreen |
| `Alt+Shift+space` | Toggle floating |
| `Alt+space` | Toggle focus tiling/floating |

### Workspaces

| Keybind | Action |
|---------|--------|
| `Alt+1/2/3` | Switch to workspace 1/2/3 |
| `Alt+Shift+1/2/3` | Move window to workspace 1/2/3 |

### Scratchpad

| Keybind | Action |
|---------|--------|
| `Alt+Shift+minus` | Move window to scratchpad |
| `Alt+minus` | Show/hide scratchpad |

### Resize Mode (`Alt+r` to enter)

| Keybind | Action |
|---------|--------|
| `h / l` | Shrink/grow width |
| `j / k` | Grow/shrink height |
| `Escape / Return` | Exit resize mode |

### i3 Management

| Keybind | Action |
|---------|--------|
| `Alt+Shift+c` | Reload i3 config |
| `Alt+Shift+r` | Restart i3 |
| `Alt+Shift+e` | Exit i3 (logout) |

### Media Keys

| Keybind | Action |
|---------|--------|
| `XF86AudioRaiseVolume` | Volume +5% |
| `XF86AudioLowerVolume` | Volume -5% |
| `XF86AudioMute` | Toggle mute |
| `XF86AudioMicMute` | Toggle mic mute |
| `XF86MonBrightnessUp` | Brightness +10% |
| `XF86MonBrightnessDown` | Brightness -10% |

---

## tmux

> Prefix = `C-f` (Ctrl+f). Keybinds below require prefix unless marked **(no prefix)**.

### Windows & Panes

| Keybind | Action |
|---------|--------|
| `C-f c` | New window (in current dir) |
| `C-f C-v` | Split vertical (in current dir) |
| `C-f C-b` | Split horizontal (in current dir) |
| `C-f C-c` | Choose window |
| `C-f C-k` | Kill window |
| `C-f C-x` | Kill pane |

### Navigation (no prefix)

| Keybind | Action |
|---------|--------|
| `Alt+h` | Select pane left |
| `Alt+j` | Select pane down |
| `Alt+k` | Select pane up |
| `Alt+l` | Select pane right |
| `C-h/j/k/l` | Smart pane switch (vim-tmux-navigator) |
| `Alt+q` | Previous window |
| `Alt+w` | Next window |

### Utilities

| Keybind | Action |
|---------|--------|
| `C-f C-s` | Toggle synchronize panes |
| `C-f C-r` | Reload tmux config |
| `C-f p` | Tmux sessionizer (fuzzy project switch) |

### Copy Mode (vi keys)

| Keybind | Action |
|---------|--------|
| `Enter` | Copy selection to system clipboard |
| `MouseDragEnd` | Copy selection to system clipboard |

---

## Neovim

> Leader = `Space`. Mode indicators: **n** = normal, **v** = visual, **i** = insert, **o** = operator-pending, **x** = visual/select, **t** = terminal.

### Navigation

| Keybind | Action | Mode |
|---------|--------|------|
| `C-h` | Window left (vim-tmux-navigator) | n |
| `C-j` | Window down (vim-tmux-navigator) | n |
| `C-k` | Window up (vim-tmux-navigator) | n |
| `C-l` | Window right (vim-tmux-navigator) | n |
| `S-l` | Next buffer | n |
| `S-h` | Previous buffer | n |
| `<leader>db` | Delete current buffer | n |

### LSP

| Keybind | Action | Mode |
|---------|--------|------|
| `gd` | Go to definition | n |
| `gD` | Go to declaration | n |
| `gi` | Go to implementation | n |
| `gr` | Go to references | n |
| `gy` | Go to type definition | n |
| `K` | Hover documentation | n |
| `C-k` | Signature help | n |
| `<leader>la` | Code action | n |
| `<leader>lr` | Rename symbol | n |
| `<leader>lf` | Format file (async) | n |
| `[d` | Previous diagnostic | n |
| `]d` | Next diagnostic | n |
| `<leader>ld` | Diagnostic float | n |

### Telescope

| Keybind | Action | Mode |
|---------|--------|------|
| `<leader>ff` | Find files | n |
| `<leader>fg` | Live grep | n |
| `<leader>fb` | Buffers | n |
| `<leader>fh` | Help tags | n |
| `<leader>fr` | Recent files | n |
| `<leader>fw` | Grep word under cursor | n |
| `<leader>/` | Fuzzy find in current buffer | n |
| `<leader>fs` | Document symbols (LSP) | n |
| `<leader>fS` | Workspace symbols (LSP) | n |
| `<leader>fd` | Diagnostics | n |
| `<leader>gc` | Git commits | n |
| `<leader>gs` | Git status | n |
| `<leader>f.` | Resume last search | n |

### Harpoon

| Keybind | Action | Mode |
|---------|--------|------|
| `<leader>ha` | Add file to harpoon | n |
| `<leader>hh` | Toggle harpoon menu | n |
| `<leader>1` | Jump to harpoon file 1 | n |
| `<leader>2` | Jump to harpoon file 2 | n |
| `<leader>3` | Jump to harpoon file 3 | n |
| `<leader>4` | Jump to harpoon file 4 | n |
| `<leader>5` | Jump to harpoon file 5 | n |

### Flash

| Keybind | Action | Mode |
|---------|--------|------|
| `s` | Flash jump | n, x, o |
| `S` | Flash treesitter select | n, x, o |
| `r` | Remote flash | o |
| `R` | Treesitter search | o, x |

> Flash also enhances `f/F/t/T` motions with labels.

### Surround

> nvim-surround uses default keybinds (no custom overrides):

| Keybind | Action | Mode |
|---------|--------|------|
| `ys{motion}{char}` | Add surround | n |
| `ds{char}` | Delete surround | n |
| `cs{old}{new}` | Change surround | n |
| `S{char}` | Surround selection | v |

**Examples:**
- `ysiw"` — surround word with `"`
- `cs"'` — change `"` to `'`
- `ds(` — delete surrounding `()`
- Visual select + `S)` — wrap selection in `()`

### Git (gitsigns)

| Keybind | Action | Mode |
|---------|--------|------|
| `]h` | Next git hunk | n |
| `[h` | Previous git hunk | n |
| `<leader>ghs` | Stage hunk | n, v |
| `<leader>ghr` | Reset hunk | n, v |
| `<leader>ghS` | Stage entire buffer | n |
| `<leader>ghu` | Undo stage hunk | n |
| `<leader>ghR` | Reset entire buffer | n |
| `<leader>ghp` | Preview hunk | n |
| `<leader>ghb` | Blame line (full) | n |
| `<leader>ghd` | Diff this | n |
| `<leader>ght` | Toggle deleted lines | n |

### Buffers (bufferline)

| Keybind | Action | Mode |
|---------|--------|------|
| `S-l` | Next buffer | n |
| `S-h` | Previous buffer | n |
| `<leader>bn` | Next buffer (bufferline) | n |
| `<leader>bp` | Prev buffer (bufferline) | n |
| `<leader>br` | Close buffers to the right | n |
| `<leader>bl` | Close buffers to the left | n |
| `<leader>bo` | Close other buffers | n |
| `<leader>bs` | Sort buffers by directory | n |
| `<leader>bP` | Toggle buffer pin | n |
| `<leader>db` | Delete current buffer | n |

### Terminal (toggleterm)

| Keybind | Action | Mode |
|---------|--------|------|
| `C-\` | Toggle vertical terminal | n, t |
| `Esc Esc` | Exit terminal mode | t |
| `jk` | Exit terminal mode | t |
| `C-h` | Navigate to left window | t |
| `C-j` | Navigate to down window | t |
| `C-k` | Navigate to up window | t |
| `C-l` | Navigate to right window | t |

### Clipboard

| Keybind | Action | Mode |
|---------|--------|------|
| `<leader>y` | Yank to system clipboard | n, v |
| `<leader>Y` | Yank line to system clipboard | n |
| `<leader>p` | Paste from system clipboard | n, v |
| `<leader>P` | Paste before from clipboard | n, v |

### Tmux Integration

| Keybind | Action | Mode |
|---------|--------|------|
| `<leader>tf` | Send file path to tmux pane | n |
| `<leader>ts` | Send selection to tmux pane | v |

### Miscellaneous

| Keybind | Action | Mode |
|---------|--------|------|
| `<leader>md` | Markdown preview toggle | n |

---

## Notes

- **i3 + tmux pane switching:** `Alt+h/j/k/l` is bound in both i3 (focus window) and tmux (select pane). When inside a terminal with tmux, the tmux binding takes precedence since i3 focuses the terminal container. Use `C-h/j/k/l` for vim-tmux-navigator aware pane/split switching.
- **Alt+q/w** are intentionally unbound in i3 so they pass through to tmux for window switching.
- **Harpoon `<leader>1-5`** vs **i3 `Alt+1-3`:** No conflict — different modifier keys.
- **Tmux sessionizer** (`C-f p`): Fuzzy-finds project directories and creates/switches tmux sessions.
- **Tmux target pane:** `<leader>tf` and `<leader>ts` send to a pane titled "agent" by default. Change with `:let g:tmux_target_pane_title = "mypane"`.
