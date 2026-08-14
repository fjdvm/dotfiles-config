return {
  "folke/flash.nvim",
  event = "VeryLazy",
  keys = {
    { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
    { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter" },
    { "r", mode = "o", function() require("flash").remote() end, desc = "Remote flash" },
    { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter search" },
  },
  opts = {
    modes = {
      -- Disable flash in regular search (/ and ?) to avoid confusion
      search = { enabled = false },
      -- Enable flash when using f/F/t/T
      char = { enabled = true },
    },
  },
}
