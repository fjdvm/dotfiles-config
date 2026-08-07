return {
  "rcarriga/nvim-notify",
  event = "VeryLazy",
  opts = {
    timeout = 3000,
    render = "compact",
    stages = "fade_in_slide_out",
    top_down = false, -- toasts appear from the bottom
    max_height = function()
      return math.floor(vim.o.lines * 0.4)
    end,
    max_width = function()
      return math.floor(vim.o.columns * 0.4)
    end,
  },
  config = function(_, opts)
    local notify = require("notify")
    notify.setup(opts)
    vim.notify = notify
  end,
}
