return {
  -- Autoformat
  'stevearc/conform.nvim',
  event = { 'BufWritePost' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      "<C-S-'>",
      function() require('conform').format { async = true, lsp_format = 'fallback' } end,
      mode = '',
      desc = '[F]ormat buffer',
    },
  },
  opts = {
    notify_on_error = false,
    format_after_save = function(bufnr)
      -- Disable for languages that don't have a well standardized coding style.
      local disable_filetypes = { c = true, cpp = true }
      if disable_filetypes[vim.bo[bufnr].filetype] then
        return nil
      else
        return {
          timeout_ms = 3000,
          lsp_format = 'fallback',
        }
      end
    end,
    formatters_by_ft = {
      lua = { 'stylua' },
      go = { 'goimports', 'gofmt' },
      c = { 'clang-format' },
      cpp = { 'clang-format' },
      cs = { 'csharpier' },
      rust = { 'rustfmt' },
      python = { 'black' },
      javascript = { 'prettier' },
      typescript = { 'prettier' },
      javascriptreact = { 'prettier' },
      typescriptreact = { 'prettier' },
      json = { 'prettier' },
      yaml = { 'prettier' },
      html = { 'prettier' },
      css = { 'prettier' },
    },
  },
}
