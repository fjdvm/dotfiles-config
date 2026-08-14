return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    delay = 300,
    icons = {
      separator = "→",
    },
    spec = {
      { "<leader>f", group = "Find (Telescope)" },
      { "<leader>l", group = "LSP" },
      { "<leader>b", group = "Buffers" },
      { "<leader>h", group = "Harpoon" },
      { "<leader>g", group = "Git" },
      { "<leader>d", group = "Delete/Debug" },
      { "<leader>t", group = "Tmux" },
      { "<leader>m", group = "Markdown" },
    },
  },
}
