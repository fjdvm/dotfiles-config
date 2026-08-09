-- Custom lualine theme that follows the nvim theme style.
-- Uses NONE backgrounds (transparent) to match the terminal-native look,
-- and inherits foreground colors from nvim highlight groups.
--
-- Since termguicolors=false, we use cterm color numbers/names.
local function make_theme()
  -- Helper: extract ctermfg from an existing highlight group
  local function ctermfg_from(group, fallback)
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = true })
    if ok and hl and hl.ctermfg then
      return hl.ctermfg
    end
    return fallback
  end

  local normal_fg = ctermfg_from("Normal", 7) -- white/light gray
  local comment_fg = ctermfg_from("Comment", 8) -- gray
  local statement_fg = ctermfg_from("Statement", 3) -- yellow
  local constant_fg = ctermfg_from("Constant", 6) -- cyan
  local special_fg = ctermfg_from("Special", 5) -- magenta

  -- Lualine with termguicolors=false needs cterm-style color specs:
  -- fg/bg as cterm color numbers, gui as style string
  local theme = {
    normal = {
      a = { fg = statement_fg, bg = "NONE", gui = "bold" },
      b = { fg = normal_fg, bg = "NONE" },
      c = { fg = comment_fg, bg = "NONE" },
    },
    insert = {
      a = { fg = constant_fg, bg = "NONE", gui = "bold" },
      b = { fg = normal_fg, bg = "NONE" },
      c = { fg = comment_fg, bg = "NONE" },
    },
    visual = {
      a = { fg = special_fg, bg = "NONE", gui = "bold" },
      b = { fg = normal_fg, bg = "NONE" },
      c = { fg = comment_fg, bg = "NONE" },
    },
    replace = {
      a = { fg = 1, bg = "NONE", gui = "bold" }, -- red
      b = { fg = normal_fg, bg = "NONE" },
      c = { fg = comment_fg, bg = "NONE" },
    },
    command = {
      a = { fg = constant_fg, bg = "NONE", gui = "bold" },
      b = { fg = normal_fg, bg = "NONE" },
      c = { fg = comment_fg, bg = "NONE" },
    },
    inactive = {
      a = { fg = comment_fg, bg = "NONE" },
      b = { fg = comment_fg, bg = "NONE" },
      c = { fg = comment_fg, bg = "NONE" },
    },
  }

  return theme
end

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = function()
    return {
      options = {
        theme = make_theme(),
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
