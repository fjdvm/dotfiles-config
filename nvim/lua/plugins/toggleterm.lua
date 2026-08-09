return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<C-\\>", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Toggle vertical terminal" },
    { "<C-\\>", "<cmd>ToggleTerm direction=vertical<cr>", mode = "t", desc = "Toggle vertical terminal" },
  },
  opts = {
    size = function(term)
      if term.direction == "vertical" then
        return math.floor(vim.o.columns * 0.4)
      elseif term.direction == "horizontal" then
        return 15
      end
    end,
    direction = "vertical",
    shade_terminals = true,
    shading_factor = 2,
    start_in_insert = true,
    persist_size = true,
    close_on_exit = true,
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    -- Terminal mode keymaps for easy escape
    function _G.set_terminal_keymaps()
      local topts = { buffer = 0 }
      vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], topts)
      vim.keymap.set("t", "jk", [[<C-\><C-n>]], topts)
      vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], topts)
      vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]], topts)
      vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], topts)
      vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], topts)
    end

    vim.cmd("autocmd! TermOpen term://*toggleterm#* lua set_terminal_keymaps()")
  end,
}
