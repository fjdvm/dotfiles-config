-- Transparency: clear background highlights so the terminal's opacity shows through.
-- Works with termguicolors=true (GUI colors).
-- Fires on ColorScheme (theme changes) and after plugins load their UI.

local transparent_groups = {
  -- Core editor
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "SignColumn",
  "EndOfBuffer",
  "MsgArea",

  -- Neo-tree (left file explorer)
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeEndOfBuffer",
  "NeoTreeWinSeparator",
  "NeoTreeFloatBorder",
  "NeoTreeFloatNormal",
  "NeoTreeTitleBar",
  "NeoTreeTabActive",
  "NeoTreeTabInactive",
  "NeoTreeTabSeparatorActive",
  "NeoTreeTabSeparatorInactive",

  -- Bufferline (tab bar)
  "BufferLineFill",
  "BufferLineBackground",
  "BufferLineTab",
  "BufferLineTabClose",
  "BufferLineSeparator",

  -- Telescope (fuzzy finder floats)
  "TelescopeNormal",
  "TelescopeBorder",
  "TelescopePromptNormal",
  "TelescopePromptBorder",
  "TelescopeResultsNormal",
  "TelescopePreviewNormal",
  "TelescopePreviewBorder",

  -- Trouble (diagnostics panel)
  "TroubleNormal",
  "TroubleNormalNC",

  -- Notify (notification popups)
  "NotifyBackground",

  -- Dashboard
  "DashboardHeader",
  "DashboardFooter",
  "DashboardCenter",

  -- Misc UI
  "VertSplit",
  "WinSeparator",
  "StatusLine",
  "StatusLineNC",
  "TabLineFill",
  "TabLine",
  "Pmenu",
  "PmenuSbar",
  "PmenuBorder",
  "PmenuExtra",
  "PmenuKind",
  "PmenuThumb",
  "PmenuMatch",

  -- Completion menu (blink.cmp)
  "BlinkCmpMenu",
  "BlinkCmpMenuBorder",
  "BlinkCmpMenuSelection",
  "BlinkCmpDoc",
  "BlinkCmpDocBorder",
  "BlinkCmpSignatureHelp",
  "BlinkCmpSignatureHelpBorder",
  "BlinkCmpLabel",
  "BlinkCmpLabelMatch",
  "BlinkCmpLabelDescription",
  "BlinkCmpKind",
  "BlinkCmpSource",
  "BlinkCmpGhostText",
}

local function set_transparent_bg()
  for _, group in ipairs(transparent_groups) do
    local ok, existing = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
    if ok and existing and next(existing) then
      existing.bg = nil
      existing.ctermbg = nil
      existing.link = nil
      -- Remove reverse attribute — it swaps fg/bg creating a visible background
      if existing.reverse then existing.reverse = nil end
      if existing.cterm and existing.cterm.reverse then existing.cterm.reverse = nil end
      pcall(vim.api.nvim_set_hl, 0, group, existing)
    else
      pcall(vim.api.nvim_set_hl, 0, group, { bg = "NONE", ctermbg = "NONE" })
    end
  end

  -- Set bright white cursor highlight (for guicursor Cursor group)
  vim.api.nvim_set_hl(0, "Cursor", { fg = "#000000", bg = "#ffffff" })
  vim.api.nvim_set_hl(0, "lCursor", { fg = "#000000", bg = "#ffffff" })
  vim.api.nvim_set_hl(0, "CursorIM", { fg = "#000000", bg = "#ffffff" })

  -- Light indent guide lines (subtle, low-contrast)
  vim.api.nvim_set_hl(0, "IblIndent", { fg = "#3b3751", nocombine = true })
  vim.api.nvim_set_hl(0, "IblScope", { fg = "#5a5478", nocombine = true })

  -- Cursor line: fully transparent (no background where you type)
  vim.api.nvim_set_hl(0, "CursorLine", { bg = "NONE" })

  -- Yank highlight: yellow flash effect
  vim.api.nvim_set_hl(0, "YankHighlight", { bg = "#f9e2af", fg = "#000000", blend = 40 })
  vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#e0def4", bg = "NONE", bold = true })
  vim.api.nvim_set_hl(0, "CursorLineSign", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "CursorLineFold", { bg = "NONE" })

  -- Visual selection: white low opacity (blend makes it semi-transparent)
  vim.api.nvim_set_hl(0, "Visual", { bg = "#ffffff", blend = 80 })
  vim.api.nvim_set_hl(0, "VisualNOS", { bg = "#ffffff", blend = 80 })

  -- Search highlights: white low opacity
  vim.api.nvim_set_hl(0, "Search", { bg = "#ffffff", blend = 70 })
  vim.api.nvim_set_hl(0, "IncSearch", { bg = "#ffffff", blend = 60 })
  vim.api.nvim_set_hl(0, "CurSearch", { bg = "#ffffff", blend = 60 })
  vim.api.nvim_set_hl(0, "Substitute", { bg = "#ffffff", blend = 70 })

  -- Completion menu: transparent background with light border
  vim.api.nvim_set_hl(0, "BlinkCmpMenu", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { fg = "#908caa", bg = "NONE" })
  vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { fg = "#908caa", bg = "NONE" })
  vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { fg = "#908caa", bg = "NONE" })
  vim.api.nvim_set_hl(0, "BlinkCmpDoc", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelp", { bg = "NONE" })
end

local augroup = vim.api.nvim_create_augroup("TransparentBackground", { clear = true })

-- Re-apply when colorscheme changes
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = set_transparent_bg,
})

-- Re-apply when neo-tree or other lazy plugins open their windows
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "neo-tree", "TelescopePrompt", "Trouble", "notify", "dashboard" },
  callback = function()
    vim.defer_fn(set_transparent_bg, 10)
  end,
})

-- Re-apply when blink.cmp or other completion plugins load
vim.api.nvim_create_autocmd("User", {
  group = augroup,
  pattern = "BlinkCmpMenuOpen",
  once = true,
  callback = set_transparent_bg,
})

-- Also re-apply shortly after VimEnter (when lazy plugins finish loading)
vim.api.nvim_create_autocmd("VimEnter", {
  group = augroup,
  callback = function()
    vim.defer_fn(set_transparent_bg, 100)
  end,
})

-- Apply immediately
set_transparent_bg()
