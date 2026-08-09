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

-- Use terminal's native colors — no fixed colorscheme plugin.
-- termguicolors = false lets Neovim inherit the terminal palette.
vim.opt.termguicolors = false
vim.opt.signcolumn = "yes"
vim.opt.fillchars = { eob = " " }

-- If no prettier config file is found, the formatter will not be used
vim.g.lazyvim_prettier_needs_config = false
