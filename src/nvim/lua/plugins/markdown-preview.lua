return {
  'iamcco/markdown-preview.nvim',
  cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
  ft = 'markdown',
  build = 'cd app && npm install',
  init = function()
    -- GitHub-flavored dark theme
    vim.g.mkdp_theme = 'dark'
    -- Page title: filename
    vim.g.mkdp_page_title = '${name} — Preview'
    -- Open preview in background (don't steal focus)
    vim.g.mkdp_auto_close = 0

    -- <C-S-v> toggle (may not work in all terminals, see <leader>mp fallback in keymaps.lua)
    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'markdown',
      callback = function(ev)
        vim.keymap.set('n', '<C-S-v>', '<cmd>MarkdownPreviewToggle<cr>', {
          buffer = ev.buf,
          desc = 'Markdown preview toggle',
        })
      end,
    })
  end,
}
