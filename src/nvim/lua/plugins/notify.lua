return {
  "rcarriga/nvim-notify",
  event = "VeryLazy",
  opts = {
    -- Only show warnings and errors, not info/debug/trace
    level = vim.log.levels.WARN,
    -- Minimal, non-intrusive style
    stages = "fade",
    timeout = 3000,
    max_width = 60,
    render = "compact",
  },
  config = function(_, opts)
    local notify = require("notify")
    notify.setup(opts)
    vim.notify = notify
  end,
}
