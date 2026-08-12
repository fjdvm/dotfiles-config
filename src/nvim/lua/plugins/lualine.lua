-- Custom lualine theme — uses rose-pine colors with transparent backgrounds
-- Matches the ThePrimeagen-style look with vibrant mode indicators.

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = function()
    -- Rose-pine colors
    local colors = {
      love = "#eb6f92",    -- red/pink
      gold = "#f6c177",    -- yellow/gold
      rose = "#ebbcba",    -- rose/warm
      pine = "#31748f",    -- teal
      foam = "#9ccfd8",    -- cyan/blue
      iris = "#c4a7e7",    -- purple
      text = "#e0def4",    -- foreground
      muted = "#6e6a86",   -- dim/gray
      none = "NONE",
    }

    local theme = {
      normal = {
        a = { fg = colors.pine, bg = colors.none, gui = "bold" },
        b = { fg = colors.text, bg = colors.none },
        c = { fg = colors.muted, bg = colors.none },
      },
      insert = {
        a = { fg = colors.foam, bg = colors.none, gui = "bold" },
        b = { fg = colors.text, bg = colors.none },
        c = { fg = colors.muted, bg = colors.none },
      },
      visual = {
        a = { fg = colors.iris, bg = colors.none, gui = "bold" },
        b = { fg = colors.text, bg = colors.none },
        c = { fg = colors.muted, bg = colors.none },
      },
      replace = {
        a = { fg = colors.love, bg = colors.none, gui = "bold" },
        b = { fg = colors.text, bg = colors.none },
        c = { fg = colors.muted, bg = colors.none },
      },
      command = {
        a = { fg = colors.gold, bg = colors.none, gui = "bold" },
        b = { fg = colors.text, bg = colors.none },
        c = { fg = colors.muted, bg = colors.none },
      },
      inactive = {
        a = { fg = colors.muted, bg = colors.none },
        b = { fg = colors.muted, bg = colors.none },
        c = { fg = colors.muted, bg = colors.none },
      },
    }

    return {
      options = {
        theme = theme,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
        disabled_filetypes = {
          statusline = { "dashboard" },
        },
      },
      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(str)
              return " " .. str:sub(1, 1)
            end,
          },
        },
        lualine_b = {
          { "branch", icon = "" },
          {
            "diff",
            symbols = { added = " ", modified = " ", removed = " " },
          },
        },
        lualine_c = {
          {
            "filename",
            path = 1, -- relative path
            symbols = { modified = " ●", readonly = " ", unnamed = "[No Name]" },
          },
        },
        lualine_x = {
          {
            "diagnostics",
            sources = { "nvim_diagnostic" },
            symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
          },
          { "filetype", icon_only = true },
        },
        lualine_y = {
          { "encoding" },
          { "fileformat", symbols = { unix = "", dos = "", mac = "" } },
        },
        lualine_z = {
          { "progress" },
          { "location" },
        },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = { modified = " ●", readonly = " " },
          },
        },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },
      extensions = { "neo-tree", "toggleterm", "trouble" },
    }
  end,
}
