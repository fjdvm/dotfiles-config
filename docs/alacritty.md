# Alacritty

GPU-accelerated terminal emulator. Acts as the visual shell for the entire environment.

---

## Configuration

File: `src/alacritty/alacritty.toml`

### Color Scheme

Tokyo Night imported from the [alacritty-themes](https://github.com/alacritty/alacritty-theme) collection:

```toml
import = ["~/.config/alacritty/themes/themes/tokyo_night.toml"]
```

The theme repository must be cloned to `~/.config/alacritty/themes/`:

```bash
git clone https://github.com/alacritty/alacritty-theme ~/.config/alacritty/themes
```

### Window

| Option | Value | Description |
|---|---|---|
| `decorations` | `"None"` | No title bar — borderless window |
| `opacity` | `0.85` | 85% opacity (background shows through) |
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

### Shell

```toml
[shell]
program = "/usr/bin/tmux"
args = ["new-session"]
```

Each new Alacritty window launches its own tmux session. Combined with tmux's `destroy-unattached = on`, sessions are ephemeral and tied to the window lifecycle.

---

## Transparency

The 85% opacity setting works with:
- Picom compositor (handles the actual transparency rendering)
- Neovim's transparency module (clears background highlights)
- tmux theme (dark background at `#1a1b26` blends with opacity)

Without picom running, the opacity setting has no visible effect.

---

## Theme Installation

The alacritty-themes collection is referenced via import path but not included in this repository. Install it separately:

```bash
mkdir -p ~/.config/alacritty
git clone https://github.com/alacritty/alacritty-theme ~/.config/alacritty/themes
```

To change themes, modify the import path in `alacritty.toml`:

```toml
import = ["~/.config/alacritty/themes/themes/dracula.toml"]
```

Available themes are listed in the [alacritty-theme repository](https://github.com/alacritty/alacritty-theme).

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
