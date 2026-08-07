-- Transparency: clear background highlights so the terminal's opacity shows through.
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
    -- Small delay to let the plugin set its highlights first
    vim.defer_fn(set_transparent_bg, 10)
  end,
})

-- Re-apply when blink.cmp or other completion plugins load and potentially override highlights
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
