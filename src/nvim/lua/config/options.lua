vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true

-- vim.opt.clipboard = "unnamedplus"  -- disabled: X11 clipboard can hang in tmux

vim.opt.swapfile = false
vim.opt.undofile = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Enable 24-bit RGB color in the TUI (required for rose-pine / gui colorschemes)
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.fillchars = { eob = " " }

-- If no prettier config file is found, the formatter will not be used
vim.g.lazyvim_prettier_needs_config = false

-- Bright/light cursor — visible against dark/transparent background
-- n-v-c: block cursor, i-ci-ve: vertical bar, r-cr-o: horizontal bar
vim.opt.guicursor = "n-v-c:block-Cursor/lCursor,i-ci-ve:ver25-Cursor/lCursor,r-cr-o:hor20-Cursor/lCursor"

-- Highlight cursor line for better visibility
vim.opt.cursorline = true
