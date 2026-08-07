# tmux

Terminal multiplexer configured for a development workflow with Tokyo Night theming and vim-style navigation.

---

## Keybindings

Prefix: **Ctrl+j** (secondary: Ctrl+f)

### No-Prefix Bindings

These work without pressing the prefix key first:

| Keybinding | Action |
|---|---|
| `Alt+h` | Select pane left |
| `Alt+j` | Select pane down |
| `Alt+k` | Select pane up |
| `Alt+l` | Select pane right |
| `Alt+q` | Previous window |
| `Alt+w` | Next window |

### Prefix Bindings

Press `Ctrl+j` then the key:

| Keybinding | Action |
|---|---|
| `Ctrl+v` | Split vertically (current directory) |
| `c` | New window (current directory) |
| `Ctrl+c` | Choose window |
| `Ctrl+k` | Kill window |
| `Ctrl+x` | Kill pane |
| `Ctrl+s` | Toggle synchronize panes |
| `Ctrl+r` | Reload tmux config |

### Copy Mode (vi)

Enter copy mode with `prefix + [`.

| Key | Action |
|---|---|
| `v` | Begin selection |
| `Enter` | Copy to clipboard (via xclip) |
| Mouse drag | Copy to clipboard (via xclip) |

---

## Session Behavior

- **destroy-unattached = on**: Sessions are automatically destroyed when the terminal window is closed. Since Alacritty creates a new tmux session per window, this prevents session accumulation.
- **base-index = 1**: Windows and panes are numbered starting from 1 (easier to reach on keyboard).

---

## Theme

Tokyo Night color palette matching Alacritty and Neovim:

| Element | Color |
|---|---|
| Status background | `#1a1b26` |
| Status foreground | `#a9b1d6` |
| Active window | `#7aa2f7` (blue) |
| Activity indicator | `#e0af68` (yellow) |
| Pane border | `#32344a` |
| Active pane border | `#7aa2f7` |

### Status Bar

Position: **top**

- Left: Session name (blue accent background)
- Right: Username, hostname, date and time
- Windows: Index and name, active window highlighted in blue

---

## Integration with Neovim

The `Alt+h/j/k/l` bindings work with the `vim-tmux-navigator` Neovim plugin. When inside Neovim, these keys navigate between Neovim splits. When at the edge of a Neovim split, they seamlessly move to the adjacent tmux pane.

---

## Options

| Option | Value | Purpose |
|---|---|---|
| `escape-time` | 0 | No delay for escape key (important for Neovim) |
| `repeat-time` | 0 | No repeat delay after window switch |
| `mouse` | on | Mouse support for selection and scrolling |
| `mode-keys` | vi | Vi-style bindings in copy mode |
| `default-terminal` | screen-256color | 256-color support |
| `terminal-overrides` | `*256col*:Tc` | True color passthrough |

---

## Workflow

1. Open Alacritty — tmux session starts automatically
2. `Alt+q/w` to switch between windows
3. `prefix + Ctrl+v` to split panes
4. `Alt+h/j/k/l` to navigate panes (crosses into Neovim seamlessly)
5. Close terminal — session is destroyed automatically
