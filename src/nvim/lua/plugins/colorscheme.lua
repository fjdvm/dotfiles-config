-- Rose Pine colorscheme — ThePrimeagen style: bold, high contrast, no italics
return {
  "rose-pine/neovim",
  name = "rose-pine",
  lazy = false,
  priority = 1000,
  opts = {
    variant = "moon", -- moon has higher contrast
    dark_variant = "moon",
    disable_background = true, -- transparent: let terminal bg show through
    disable_float_background = true,
    disable_italics = true, -- ThePrimeagen style: no italics
    styles = {
      bold = true,
      italic = false,
      transparency = true,
    },
    highlight_groups = {
      -- Ensure full transparency
      Normal = { bg = "NONE" },
      NormalNC = { bg = "NONE" },
      NormalFloat = { bg = "NONE" },
      FloatBorder = { bg = "NONE" },
      SignColumn = { bg = "NONE" },
      StatusLine = { bg = "NONE" },
      StatusLineNC = { bg = "NONE" },
      -- Cursor line: fully transparent
      CursorLine = { bg = "NONE" },
      CursorLineNr = { fg = "#e0def4", bg = "NONE", bold = true },
      -- Visual selection: white low opacity
      Visual = { bg = "#ffffff", blend = 80 },
      VisualNOS = { bg = "#ffffff", blend = 80 },
      -- Search highlights: white low opacity
      Search = { bg = "#ffffff", blend = 70 },
      IncSearch = { bg = "#ffffff", blend = 60 },
      CurSearch = { bg = "#ffffff", blend = 60 },
      Substitute = { bg = "#ffffff", blend = 70 },

      -- ThePrimeagen style: bold keywords, functions, types
      ["@keyword"] = { bold = true },
      ["@keyword.return"] = { bold = true },
      ["@keyword.function"] = { bold = true },
      ["@keyword.operator"] = { bold = true },
      ["@conditional"] = { bold = true },
      ["@repeat"] = { bold = true },
      ["@exception"] = { bold = true },
      ["@include"] = { bold = true },
      ["@function"] = { bold = true },
      ["@function.call"] = { bold = true },
      ["@function.method"] = { bold = true },
      ["@method"] = { bold = true },
      ["@type"] = { bold = true },
      ["@type.builtin"] = { bold = true },
      ["@constructor"] = { bold = true },
      ["@constant"] = { bold = true },
      ["@constant.builtin"] = { bold = true },
      ["@boolean"] = { bold = true },
      ["@variable.builtin"] = { bold = true },
      ["@tag"] = { bold = true },
    },
  },
  config = function(_, opts)
    require("rose-pine").setup(opts)
    vim.cmd("colorscheme rose-pine")
  end,
}
