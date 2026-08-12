# Alacritty

GPU-accelerated terminal emulator. Acts as the visual shell for the entire environment.

---

## Configuration

File: `src/alacritty/alacritty.toml`

### Color Scheme

Rose Pine palette defined inline — no external theme import required. Pure black background (`#000000`) with Rose Pine foreground colors for a ThePrimeagen-style high-contrast transparent look.

```toml
[colors.primary]
background = '#000000'
foreground = '#e0def4'
```

No theme repository clone is needed. All colors are self-contained in `alacritty.toml`.

### Window

| Option | Value | Description |
|---|---|---|
| `decorations` | `"None"` | No title bar — borderless window |
| `opacity` | `0.75` | 75% opacity (high transparency, background shows through) |
| `startup_mode` | `"Maximized"` | Opens maximized |
| `dynamic_padding` | `true` | Auto-adjusts padding on resize |
| `padding` | `x=10, y=10` | Inner padding in pixels |
| `resize_increments` | `true` | Resize by cell size |

### Font

| Option | Value |
|---|---|
| Family | FiraCode Nerd Font |
| Style | Regular (normal), Bold (bold), Regular (italic) |
| Size | 12.0 |

The italic style is intentionally set to Regular — true italics are not used in this configuration.

### Cursor

- Shape: Block
- Blinking: Off
- Vi mode cursor: Block, no blinking
- Cursor color: bright white (`#ffffff`) on black text (`#000000`)

### Shell

```toml
[shell]
program = "/usr/bin/tmux"
args = ["new-session"]
```

Each new Alacritty window launches its own tmux session. Combined with tmux's `destroy-unattached = on`, sessions are ephemeral and tied to the window lifecycle.

---

## Color Palette (Rose Pine)

The full Rose Pine palette is defined inline:

| Color | Normal | Bright |
|---|---|---|
| Black | `#26233a` | `#6e6a86` |
| Red | `#eb6f92` | `#eb6f92` |
| Green | `#31748f` | `#31748f` |
| Yellow | `#f6c177` | `#f6c177` |
| Blue | `#9ccfd8` | `#9ccfd8` |
| Magenta | `#c4a7e7` | `#c4a7e7` |
| Cyan | `#ebbcba` | `#ebbcba` |
| White | `#e0def4` | `#e0def4` |

Selection colors: foreground `#e0def4`, background `#403d52`.

---

## Transparency

The 75% opacity setting works with:
- Picom compositor (handles the actual transparency rendering)
- Neovim's Rose Pine colorscheme (`disable_background = true`) and transparency module (clears background highlights)
- tmux theme (dark background blends with opacity)

Without picom running, the opacity setting has no visible effect.

---

## Window Management

Since `decorations = "None"` removes the title bar:

- **Move window**: Use i3's `mod+Shift+h/j/k/l` or `mod + mouse drag`
- **Resize window**: i3 resize mode (`mod+r`) or `mod + right-click drag`
- **Close window**: `mod+Shift+q` (i3) or `exit` in the shell

---

## Symlink Setup

```bash
mkdir -p ~/.config/alacritty
ln -sf ~/dotfiles/src/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml
```

Changes take effect immediately — Alacritty hot-reloads its configuration file.
