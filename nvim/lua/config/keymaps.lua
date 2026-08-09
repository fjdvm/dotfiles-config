vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Target tmux pane title for send commands (change with :let g:tmux_target_pane_title = "mypane")
vim.g.tmux_target_pane_title = "agent"

-- NOTE: <C-h/j/k/l> window navigation is handled by vim-tmux-navigator plugin

-- Moving through buffers
vim.keymap.set('n', '<S-l>', ':bnext<CR>', { desc = 'Moving to next buffer' })
vim.keymap.set('n', '<S-h>', ':bprev<CR>', { desc = 'Moving to previous buffer' })
vim.keymap.set('n', '<leader>db', ':bd<CR>', { desc = 'Delete current buffer' })

-- Tmux integration: helpers
local function get_tmux_pane_by_title(title)
  local result = vim.fn.system(
    "tmux list-panes -a -F '#{pane_title} #{pane_id}'"
  )
  for line in result:gmatch('[^\n]+') do
    local pane_title, pane_id = line:match('^(.+) (%%[0-9]+)$')
    if pane_title and pane_title == title then
      return pane_id
    end
  end
  return nil
end

local function send_to_tmux(text)
  local target_title = vim.g.tmux_target_pane_title or "agent"
  local pane_id = get_tmux_pane_by_title(target_title)
  if not pane_id then
    vim.notify('Tmux pane with title "' .. target_title .. '" not found', vim.log.levels.WARN)
    return
  end
  -- Escape any special characters and send
  local escaped = text:gsub("'", "'\\''")
  vim.fn.system("tmux send-keys -t " .. pane_id .. " '" .. escaped .. "' Enter")
end

-- <leader>tf — Send current file path to target tmux pane
vim.keymap.set('n', '<leader>tf', function()
  local filepath = vim.fn.expand('%:p')
  if filepath == '' then
    vim.notify('No file path for current buffer', vim.log.levels.WARN)
    return
  end
  send_to_tmux(filepath)
  vim.notify('Sent file path to tmux pane', vim.log.levels.INFO)
end, { desc = 'Send file path to tmux pane' })

-- <leader>ts — Send visual selection to target tmux pane
vim.keymap.set('v', '<leader>ts', function()
  -- Get visual selection
  vim.cmd('noau normal! "vy')
  local selection = vim.fn.getreg('v')
  if selection == '' then
    vim.notify('Empty selection', vim.log.levels.WARN)
    return
  end
  -- Send each line individually
  for line in selection:gmatch('[^\n]+') do
    send_to_tmux(line)
  end
  vim.notify('Sent selection to tmux pane', vim.log.levels.INFO)
end, { desc = 'Send visual selection to tmux pane' })

-- Markdown preview toggle (fallback for terminals that don't support Ctrl+Shift+V)
vim.keymap.set('n', '<leader>md', '<cmd>MarkdownPreviewToggle<cr>', { desc = 'Markdown preview toggle' })

-- Clipboard (explicit, avoids X11 hangs)
vim.keymap.set({"n", "v"}, "<leader>y", '"+y', { desc = "Yank to clipboard" })
vim.keymap.set("n", "<leader>Y", '"+Y', { desc = "Yank line to clipboard" })
vim.keymap.set({"n", "v"}, "<leader>p", '"+p', { desc = "Paste from clipboard" })
vim.keymap.set({"n", "v"}, "<leader>P", '"+P', { desc = "Paste before from clipboard" })
