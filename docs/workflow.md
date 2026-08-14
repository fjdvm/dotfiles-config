# Workflow Guide

A practical guide to using this setup end-to-end. Not a keybind reference — see the
individual docs for that. This is about *how* the tools fit together into a daily
workflow.

---

## Getting Started

When you log in, i3 launches and immediately sets up three workspaces:

1. **Workspace 1** — A plain Alacritty terminal (which auto-starts tmux via shell config)
2. **Workspace 2** — Alacritty running Neovim directly (`alacritty -e nvim`)
3. **Workspace 3** — Firefox

Alacritty is configured to run `tmux new-session` as its shell program, so every
terminal you open is already inside tmux. You never need to manually type `tmux` —
it's always there.

The terminal is transparent (75% opacity, pure black background), maximized with no
window decorations, and uses FiraCode Nerd Font for ligatures and icons. The prompt
is Starship, showing git branch/status and the active language runtime — minimal
but informative.

You land on workspace 1 in a tmux session, ready to go.

---

## Daily Workflow

### Switching Projects with the Sessionizer

The sessionizer (`~/.local/bin/tmux-sessionizer`) is the core of project switching.
It uses `fzf` to list all directories under `~/workspace/`, creates (or attaches to)
a tmux session named after the selected directory, and drops you in its root.

**To switch projects:**

```
C-f p → fzf opens → select a project → you're in a named tmux session at that project root
```

Each project gets its own tmux session. Sessions persist — switching away doesn't kill
them. You can have `dotfiles`, `sentracx`, and `api-gateway` all running simultaneously,
each with their own window layout, and flip between them with `C-f p`.

### Navigating Workspaces

You only have three workspaces. Keep it simple:

- `Alt+1` — Terminal / tmux (where you code, run commands)
- `Alt+2` — Dedicated Neovim instance (for when you want nvim without tmux overhead)
- `Alt+3` — Browser (docs, PRs, design references)

Most of the time you'll live in workspace 1 (tmux + nvim inside tmux). Workspace 2
is useful when you want a full-screen nvim session that isn't inside tmux (slightly
faster rendering, no prefix key conflicts).

### The Scratchpad

The scratchpad is a hidden floating window. Use it for quick, throwaway tasks:

- `Alt+Shift+minus` — Send the current window to the scratchpad (hides it)
- `Alt+minus` — Toggle the scratchpad visible/hidden

**Use case:** You're deep in code and need to quickly check something — run a `curl`,
check `htop`, look up a man page. Pop the scratchpad, do your thing, dismiss it.
Your main workspace stays undisturbed.

---

## Editing Code

The typical flow: open nvim inside tmux, find files, pin the ones you're working on,
jump around fast.

### Finding and Opening Files

**Telescope** is your fuzzy finder inside Neovim:

- `<leader>ff` — Find files (respects .gitignore)
- `<leader>fg` — Live grep across the project (ripgrep under the hood)
- `<leader>fb` — Browse open buffers

Start typing part of a filename or a string you remember — Telescope narrows it down
instantly. This replaces the need for a file tree in most cases.

### Pinning Files with Harpoon

When you're working on a feature, you typically touch 3–5 files repeatedly. Instead
of re-finding them each time:

1. Open the file
2. Pin it to Harpoon (`<leader>ha` to add)
3. Jump back to it instantly with `<leader>1` through `<leader>5`

**Example:** Working on an API endpoint, you pin:
- The route handler (`<leader>1` — slot 1)
- The service layer (`<leader>2` — slot 2)
- The test file (`<leader>3` — slot 3)
- The types/model (`<leader>4` — slot 4)

Now you bounce between them with two keystrokes. No file tree, no fuzzy finding,
just instant jumps. Open the harpoon menu with `<leader>hh` to reorder or remove pins.

### Fast Navigation with Flash

Flash lets you jump to any visible character on screen in two keystrokes:

1. Trigger flash (`s` in normal mode)
2. Type the character(s) you want to jump to
3. Flash highlights all matches with labels — press the label to land there

This replaces slow motions like `15j` or reaching for the mouse. See a function name
across the screen? `s` + first two chars + label = you're there.

### LSP Navigation

Once you're in a file, LSP gives you semantic navigation:

- `gd` — Go to definition
- `gr` — Find references
- `K` — Hover documentation
- `<leader>rn` — Rename symbol across the project
- `<leader>ca` — Code actions (auto-imports, refactors)
- `]d` / `[d` — Jump between diagnostics

**Typical flow:** You see a function call, hit `gd` to jump to its definition, read
the implementation, hit `<C-o>` to jump back. Or `gr` to see everywhere it's used
before refactoring.

---

## Git Workflow

### In-Editor Git with Gitsigns

Gitsigns shows change indicators in the sign column (left gutter) — added lines,
modified lines, deleted lines. You never need to leave nvim to understand what changed:

- `]h` / `[h` — Jump between hunks (changed sections)
- `<leader>ghs` — Stage the current hunk
- `<leader>ghr` — Reset (discard) the current hunk
- `<leader>ghp` — Preview the hunk diff inline
- `<leader>ghb` — Blame the current line

**Workflow:** Make changes, jump through hunks with `]h`, stage what you want with
`<leader>ghs`, discard what you don't with `<leader>ghr`. Commit without leaving nvim.

### Git Aliases from .gitconfig

For everything else, drop to the tmux pane (or use a split):

```bash
git st          # status -sb (short, with branch info)
git lg          # pretty log — oneline, graph, last 20 commits
git co feature  # checkout
git cm "msg"    # commit -m
git ca          # amend last commit (no edit)
git undo        # soft reset last commit (keeps changes staged)
git unstage     # reset HEAD -- (unstage everything)
git wip         # quick "wip" commit — add all + commit
```

**Typical flow:** Code in nvim, stage hunks with gitsigns, drop to terminal:
```
git st        → see what's staged
git cm "feat: add user validation"
git lg        → verify the commit looks right
```

### Merge Conflicts

The gitconfig uses `diff3` conflict style, which shows the original (base) text
alongside both sides. Combined with `rerere` (remember recorded resolution), Git
learns how you resolve conflicts and auto-applies the same resolution next time.

Pull is configured to rebase by default (`pull.rebase = true`), keeping history
linear without merge commits.

---

## Terminal Workflow

### Sessions vs Windows vs Panes

Think of it as a hierarchy:

| Level   | What it is                        | When to use                         |
|---------|-----------------------------------|-------------------------------------|
| Session | A project context                 | One per project (via sessionizer)   |
| Window  | A tab within a session            | Different tasks within a project    |
| Pane    | A split within a window           | Side-by-side views (code + output)  |

**Sessions** are for project isolation. Your `dotfiles` session has its own layout,
its own windows, its own working directory. Switching sessions (`C-f p`) is switching
context entirely.

**Windows** (tabs) are for different tasks in the same project. Window 1 might be
nvim, window 2 might be a dev server, window 3 might be running tests. Switch with
`Alt+q` (previous) and `Alt+w` (next).

**Panes** are for seeing two things at once. Split vertically (`C-f C-v`) to have
code on the left and a test runner on the right. Split horizontally (`C-f C-b`) for
a terminal below your editor.

### Navigating Panes Seamlessly

Tmux is configured with **vim-tmux-navigator** — the same `C-h/j/k/l` keys that
move between Vim splits also move between tmux panes. If you're in nvim and hit
`C-l`, it checks: is there a vim split to the right? If yes, move there. If no,
move to the tmux pane on the right. It's seamless.

This means you can have nvim in one pane and a terminal in another, and navigate
between them with the same keys you use inside nvim. No mental context switch.

### Practical Layout Example

A common setup for feature development:

```
┌─────────────────────────────┬──────────────────┐
│                             │                  │
│          Neovim             │   Dev server     │
│    (editing code)           │   (logs scroll)  │
│                             │                  │
├─────────────────────────────┴──────────────────┤
│              Test runner / shell                │
└────────────────────────────────────────────────┘
```

Create this with:
1. Start in nvim (full window)
2. `C-f C-v` — vertical split, new pane on the right for the dev server
3. `C-f C-b` — horizontal split on the right pane for tests

Navigate everywhere with `C-h/j/k/l`.

---

## Tips & Tricks

### The Sessionizer is Your App Launcher

Don't `cd` into projects manually. `C-f p` gives you a fzf list of everything in
`~/workspace/`. Pick one, and you're in a dedicated session at that directory. Come
back later, and everything is still there — windows, panes, scroll history.

### Scratchpad for Interruptions

Someone asks you a quick question? `Alt+minus` to pop the scratchpad, look something
up, `Alt+minus` to dismiss. Your flow stays intact.

### Flash Replaces the Mouse

Anytime you'd reach for the mouse to click somewhere on screen — use Flash instead.
`s` + two characters + label. Faster than lifting your hands off the keyboard.

### Harpoon for Feature Work

Every time you start a new feature, clear your Harpoon list and pin the 3–4 files
you'll be bouncing between. You'll move between them 50+ times during development —
each jump is one keystroke instead of a fuzzy search.

### Use `git wip` Liberally

Working on something, need to context-switch? `git wip` stages everything and
commits with message "wip". When you come back, `git undo` soft-resets it back.
Your changes are safely committed but easy to resume.

### Tmux Copy Mode

Hit `C-f [` to enter copy mode (vim keybinds). Navigate with `h/j/k/l`, select with
`v`, yank with `Enter` — it goes straight to the system clipboard (via xclip).
Useful for copying command output, log lines, error messages.

### Aggressive Resize

Tmux is configured with `aggressive-resize` — if you have multiple terminals
attached to the same session (e.g., on different monitors), each sizes independently.
No more tiny windows because a smaller terminal is attached somewhere.

### The Prompt Tells You What You Need

Starship shows: directory, git branch, git status (modified/staged/conflicts), and
the active runtime (Node, Rust, Go, .NET, Python) with its version. If you're in a
dirty git repo on a feature branch with Node 20, you see it at a glance without
running any commands.
