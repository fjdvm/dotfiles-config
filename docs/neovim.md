# Neovim

Lua-based configuration using lazy.nvim as the plugin manager. Designed for polyglot development with LSP, autocompletion, and format-on-save.

---

## Architecture

```
init.lua                    # Entry point — loads modules in order
lua/
├── lsp.lua                 # LSP server configurations and on_attach keymaps
├── config/
│   ├── options.lua         # Editor options (tabs, numbers, clipboard, termguicolors)
│   ├── keymaps.lua         # Global keymaps + tmux integration helpers
│   ├── autocmds.lua        # Autocommands (yank highlight with flash effect)
│   ├── filetypes.lua       # Custom filetype associations
│   ├── lazy.lua            # Plugin manager bootstrap + setup
│   └── transparency.lua    # Background clearing for terminal opacity
└── plugins/                # One file per plugin (lazy.nvim spec)
    └── colorscheme.lua     # Rose Pine theme configuration
```

Load order: `options` -> `keymaps` -> `autocmds` -> `filetypes` -> `lsp` -> `lazy` (plugins) -> `transparency`.

---

## Keybindings

Leader key: `Space`

### Navigation

| Keybinding | Action |
|---|---|
| `Ctrl+h/j/k/l` | Navigate between vim/tmux panes (vim-tmux-navigator) |
| `Shift+l` | Next buffer |
| `Shift+h` | Previous buffer |
| `<leader>db` | Delete current buffer |

### LSP

| Keybinding | Action |
|---|---|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | References |
| `gy` | Type definition |
| `K` | Hover documentation |
| `Ctrl+k` | Signature help |
| `<leader>la` | Code action |
| `<leader>lr` | Rename |
| `<leader>lf` | Format (async) |
| `<leader>ld` | Diagnostic float |
| `[d` / `]d` | Previous/next diagnostic |

### File Explorer (Neo-tree)

| Keybinding | Action |
|---|---|
| `<leader>e` | Toggle Neo-tree (left panel) |

### Fuzzy Finder (Telescope)

| Keybinding | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |

### Diagnostics (Trouble)

| Keybinding | Action |
|---|---|
| `<leader>xx` | Workspace diagnostics |
| `<leader>xd` | Document diagnostics |
| `<leader>xl` | Location list |
| `<leader>xq` | Quickfix list |

### Bufferline

| Keybinding | Action |
|---|---|
| `<leader>bn` | Next buffer (bufferline) |
| `<leader>bp` | Previous buffer (bufferline) |
| `<leader>br` | Close buffers to right |
| `<leader>bl` | Close buffers to left |
| `<leader>bo` | Close other buffers |
| `<leader>bs` | Sort by directory |
| `<leader>bP` | Toggle pin |

### Terminal (ToggleTerm)

| Keybinding | Action |
|---|---|
| `Ctrl+\` | Toggle vertical terminal |
| `Esc Esc` | Exit terminal mode |
| `jk` | Exit terminal mode |

### tmux Integration

| Keybinding | Action |
|---|---|
| `<leader>tf` | Send current file path to tmux pane |
| `<leader>ts` (visual) | Send selection to tmux pane |

Target pane is identified by title (default: `"agent"`). Change with `:let g:tmux_target_pane_title = "mypane"`.

### Formatting

| Keybinding | Action |
|---|---|
| `Ctrl+Shift+'` | Format buffer (manual) |

Format-on-save is enabled by default (except for C/C++). A 3-second timeout prevents hangs if a formatter is unresponsive.

### Clipboard

System clipboard is accessed explicitly (not automatic) to avoid X11 hangs:

| Keybinding | Action |
|---|---|
| `<leader>y` | Yank to system clipboard |
| `<leader>Y` | Yank line to system clipboard |
| `<leader>p` | Paste from system clipboard |
| `<leader>P` | Paste before from system clipboard |

### AI Completions (Supermaven)

| Keybinding | Action |
|---|---|
| `Ctrl+l` | Accept AI suggestion |
| `Ctrl+j` | Accept next word |
| `Ctrl+]` | Dismiss suggestion |
| `:SupermavenToggle` | Toggle AI completions on/off |

### Markdown

| Keybinding | Action |
|---|---|
| `<leader>md` | Toggle markdown preview |
| `Ctrl+Shift+v` | Toggle markdown preview (in .md files) |

---

## LSP Servers

Each server is scoped to its relevant filetypes and only starts when you open a matching file:

| Server | Language | Filetypes |
|---|---|---|
| lua_ls | Lua | `lua` |
| pyright | Python | `python` |
| ruff | Python (linting/formatting) | `python` |
| ts_ls | TypeScript / JavaScript | `javascript`, `javascriptreact`, `typescript`, `typescriptreact` |
| eslint | JS/TS linting | `javascript`, `javascriptreact`, `typescript`, `typescriptreact` |
| gopls | Go | `go`, `gomod`, `gowork`, `gotmpl` |
| clangd | C / C++ | `c`, `cpp`, `objc`, `objcpp` |
| omnisharp | C# | `cs` |
| rust_analyzer | Rust | `rust` |
| tailwindcss | Tailwind CSS | `html`, `css`, `javascriptreact`, `typescriptreact`, `svelte`, `vue` |
| intelephense | PHP | `php` |
| djlsp | Django | `python` |

Servers are installed automatically via mason-lspconfig. Note: `omnisharp` requires a `.csproj`/`.sln` and `rust_analyzer` requires a `Cargo.toml` to provide completions.

---

## Formatters

| Language | Formatter |
|---|---|
| Lua | stylua |
| Go | goimports, gofmt |
| C/C++ | clang-format |
| C# | csharpier |
| Rust | rustfmt |
| Python | black |
| JS/TS/JSON/YAML/HTML/CSS | prettier |

---

## Linters

| Language | Linter |
|---|---|
| Python | ruff |
| Go | golangci-lint |

Linting runs on BufReadPost, BufWritePost, and InsertLeave.

---

## Plugin List

| Plugin | Purpose |
|---|---|
| lazy.nvim | Plugin manager |
| rose-pine/neovim | Colorscheme (Rose Pine Moon variant) |
| blink.cmp | Autocompletion |
| LuaSnip | Snippet engine |
| supermaven-nvim | AI code completions (inline ghost text) |
| mason.nvim | LSP/tool installer |
| mason-lspconfig.nvim | Mason-LSP bridge |
| mason-tool-installer.nvim | Auto-install formatters/linters |
| nvim-lspconfig | LSP configuration |
| conform.nvim | Formatting (with 3s timeout) |
| nvim-lint | Linting |
| neo-tree.nvim | File explorer |
| telescope.nvim | Fuzzy finder |
| telescope-fzf-native.nvim | FZF sorter for Telescope |
| nvim-treesitter | Syntax highlighting |
| bufferline.nvim | Tab/buffer bar |
| lualine.nvim | Status line (Rose Pine colors) |
| trouble.nvim | Diagnostics list |
| toggleterm.nvim | Integrated terminal |
| vim-tmux-navigator | Vim/tmux pane navigation |
| nvim-autopairs | Auto-close brackets |
| indent-blankline.nvim | Indentation guides |
| dashboard-nvim | Startup screen |
| markdown-preview.nvim | Browser markdown preview |
| nvim-web-devicons | File type icons |
| nvim-lsp-file-operations | LSP-aware file operations |

---

## Design Decisions

- **termguicolors = true**: Enables 24-bit RGB colors in the terminal, required for the Rose Pine colorscheme to display correctly.
- **Rose Pine colorscheme**: Moon variant with `disable_background = true` for full transparency. ThePrimeagen-style bold keywords, no italics.
- **Transparency module**: Clears background highlights on all UI elements so the terminal's 75% opacity setting shows through. Adds custom highlights for cursor (white block), visual selection (white low-opacity blend), search (white blend), yank flash (yellow), and indentation guides (subtle rose-pine colors).
- **guicursor**: Bright white block cursor in normal/visual/command mode, vertical bar in insert mode, horizontal bar in replace mode — all highly visible against transparent background.
- **cursorline = true**: Cursor line enabled for better visibility (with transparent background via highlight override).
- **blink.cmp over nvim-cmp**: Newer, faster, simpler API with built-in ghost text and signature help.
- **Lualine with Rose Pine colors**: Custom theme using rose-pine palette directly (pine, foam, iris, love, gold) with transparent backgrounds.
- **swapfile = false**: Avoids stale swap file accumulation when sessions are killed. `undofile = true` provides persistent undo history as a safety net.
- **Explicit clipboard**: System clipboard is not automatic (`unnamedplus` disabled) because X11 clipboard operations can hang in tmux when the display server is unavailable. Use `<leader>y`/`<leader>p` for explicit clipboard access.
- **Filetype-scoped LSPs**: Each language server only starts for its relevant filetypes, preventing heavy servers (OmniSharp, tailwindcss) from consuming resources on unrelated files.
- **Format timeout**: conform.nvim has a 3-second timeout to prevent editor hangs if a formatter is unresponsive.
- **Indent guides**: Thin `┊` character (instead of `│`) for subtler indentation visualization.
