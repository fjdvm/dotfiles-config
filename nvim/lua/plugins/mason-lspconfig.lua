return {
  "mason-org/mason-lspconfig.nvim",
  opts = {
    ensure_installed = {
      "lua_ls",
      "rust_analyzer",
      "gopls",
      "ts_ls",
      "pyright",
      "eslint",
      "tailwindcss",
      "intelephense",
      "djlsp",
      "clangd",
      "omnisharp",
    },
  },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
    {
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      opts = {
        ensure_installed = {
          -- formatters
          "black",
          "goimports",
          "clang-format",
          "csharpier",
          "prettier",
          "stylua",
          -- linters
          "ruff",
          "golangci-lint",
        },
      },
    },
  },
}
