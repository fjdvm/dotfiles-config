return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add          = { text = "│" },
      change       = { text = "│" },
      delete       = { text = "━" },
      topdelete    = { text = "‾" },
      changedelete = { text = "~" },
      untracked    = { text = "┆" },
    },
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns
      local map = vim.keymap.set
      local opts = { buffer = bufnr }

      -- Navigation between hunks
      map("n", "]h", gs.next_hunk, vim.tbl_extend("force", opts, { desc = "Next git hunk" }))
      map("n", "[h", gs.prev_hunk, vim.tbl_extend("force", opts, { desc = "Prev git hunk" }))

      -- Actions
      map("n", "<leader>ghs", gs.stage_hunk, vim.tbl_extend("force", opts, { desc = "Stage hunk" }))
      map("n", "<leader>ghr", gs.reset_hunk, vim.tbl_extend("force", opts, { desc = "Reset hunk" }))
      map("v", "<leader>ghs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, vim.tbl_extend("force", opts, { desc = "Stage hunk (visual)" }))
      map("v", "<leader>ghr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, vim.tbl_extend("force", opts, { desc = "Reset hunk (visual)" }))
      map("n", "<leader>ghS", gs.stage_buffer, vim.tbl_extend("force", opts, { desc = "Stage buffer" }))
      map("n", "<leader>ghu", gs.undo_stage_hunk, vim.tbl_extend("force", opts, { desc = "Undo stage hunk" }))
      map("n", "<leader>ghR", gs.reset_buffer, vim.tbl_extend("force", opts, { desc = "Reset buffer" }))
      map("n", "<leader>ghp", gs.preview_hunk, vim.tbl_extend("force", opts, { desc = "Preview hunk" }))
      map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, vim.tbl_extend("force", opts, { desc = "Blame line" }))
      map("n", "<leader>ghd", gs.diffthis, vim.tbl_extend("force", opts, { desc = "Diff this" }))
      map("n", "<leader>ght", gs.toggle_deleted, vim.tbl_extend("force", opts, { desc = "Toggle deleted" }))
    end,
  },
}
