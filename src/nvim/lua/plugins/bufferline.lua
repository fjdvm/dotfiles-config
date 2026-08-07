return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  opts = {
    options = {
      diagnostics = "nvim_lsp",
      -- Neo-tree opens on the left; offset bufferline so tabs don't overlap
      offsets = {
        {
          filetype = "neo-tree",
          text = "File Explorer",
          highlight = "Directory",
          separator = true,
        },
      },
      separator_style = "slant",
      show_buffer_close_icons = true,
      show_close_icon = false,
    },
  },
  keys = {
    -- Use <leader>bn/<leader>bp to avoid collision with existing S-l/S-h
    { "<leader>bn", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer (bufferline)" },
    { "<leader>bp", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer (bufferline)" },
    { "<leader>br", "<cmd>BufferLineCloseRight<cr>", desc = "Close buffers to the right" },
    { "<leader>bl", "<cmd>BufferLineCloseLeft<cr>", desc = "Close buffers to the left" },
    { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
    { "<leader>bs", "<cmd>BufferLineSortByDirectory<cr>", desc = "Sort buffers by directory" },
    { "<leader>bP", "<cmd>BufferLineTogglePin<cr>", desc = "Toggle buffer pin" },
  },
}
