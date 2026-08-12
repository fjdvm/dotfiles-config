return {
  "supermaven-inc/supermaven-nvim",
  event = "InsertEnter",
  opts = {
    keymaps = {
      accept_suggestion = "<C-l>",
      clear_suggestion = "<C-]>",
      accept_word = "<C-j>",
    },
    -- Don't show inline suggestion color too aggressively
    color = {
      suggestion_color = "#585858",
    },
  },
  config = function(_, opts)
    require("supermaven-nvim").setup(opts)

    -- Toggle command: :SupermavenToggle
    vim.api.nvim_create_user_command("SupermavenToggle", function()
      local api = require("supermaven-nvim.api")
      if api.is_running() then
        api.stop()
        vim.notify("Supermaven OFF", vim.log.levels.INFO)
      else
        api.start()
        vim.notify("Supermaven ON", vim.log.levels.INFO)
      end
    end, { desc = "Toggle Supermaven AI completions" })
  end,
}
