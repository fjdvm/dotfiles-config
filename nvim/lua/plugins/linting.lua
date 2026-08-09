return {
  'mfussenegger/nvim-lint',
  event = { 'BufReadPost', 'BufWritePost', 'InsertLeave' },
  config = function()
    local lint = require('lint')

    lint.linters_by_ft = {
      python = { 'ruff' },
      go = { 'golangcilint' },
    }

    vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufWritePost', 'InsertLeave' }, {
      callback = function()
        -- Only lint if the buffer has a file associated
        if vim.bo.buftype == '' then
          lint.try_lint()
        end
      end,
    })
  end,
}
