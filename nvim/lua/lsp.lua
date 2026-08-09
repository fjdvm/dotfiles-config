-- lua/lsp.lua

local function on_attach(_, bufnr)
	local map = vim.keymap.set
	local opts = { buffer = bufnr, silent = true }

	-- navigation
	map("n", "gd", vim.lsp.buf.definition, opts)
	map("n", "gD", vim.lsp.buf.declaration, opts)
	map("n", "gi", vim.lsp.buf.implementation, opts)
	map("n", "gr", vim.lsp.buf.references, opts)
	map("n", "gy", vim.lsp.buf.type_definition, opts)

	-- info
	map("n", "K", vim.lsp.buf.hover, opts)
	map("n", "<C-k>", vim.lsp.buf.signature_help, opts)

	-- actions
	map("n", "<leader>la", vim.lsp.buf.code_action, opts)
	map("n", "<leader>lr", vim.lsp.buf.rename, opts)
	map("n", "<leader>lf", function()
		vim.lsp.buf.format({ async = true })
	end, opts)

	-- diagnostics
	map("n", "[d", vim.diagnostic.goto_prev, opts)
	map("n", "]d", vim.diagnostic.goto_next, opts)
	map("n", "<leader>ld", vim.diagnostic.open_float, opts)
end

-- Lua
vim.lsp.config("lua_ls", {
	on_attach = on_attach,
	filetypes = { "lua" },
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
		},
	},
})

-- Python
vim.lsp.config("pyright", {
	on_attach = on_attach,
	filetypes = { "python" },
})

-- TypeScript / JavaScript
vim.lsp.config("ts_ls", {
	on_attach = on_attach,
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
})

-- Go
vim.lsp.config("gopls", {
	on_attach = on_attach,
	filetypes = { "go", "gomod", "gowork", "gotmpl" },
	settings = {
		gopls = {
			analyses = {
				unusedparams = true,
			},
			staticcheck = true,
		},
	},
})

-- C / C++
vim.lsp.config("clangd", {
	on_attach = on_attach,
	filetypes = { "c", "cpp", "objc", "objcpp" },
	cmd = { "clangd", "--background-index", "--clang-tidy" },
})

-- C#
vim.lsp.config("omnisharp", {
	on_attach = on_attach,
	filetypes = { "cs" },
})

-- Rust
vim.lsp.config("rust_analyzer", {
	on_attach = on_attach,
	filetypes = { "rust" },
	settings = {
		["rust-analyzer"] = {
			checkOnSave = true,
			check = {
				command = "clippy",
			},
		},
	},
})

-- HTML, CSS, & Javascript (ESLint)
vim.lsp.config("eslint", {
	on_attach = on_attach,
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
})

-- Tailwind CSS
vim.lsp.config("tailwindcss", {
	on_attach = on_attach,
	filetypes = { "html", "css", "javascriptreact", "typescriptreact", "svelte", "vue" },
})

-- PHP
vim.lsp.config("intelephense", {
	on_attach = on_attach,
	filetypes = { "php" },
})

-- Django
vim.lsp.config("djlsp", {
	on_attach = on_attach,
	filetypes = { "python" },
})

vim.lsp.enable({
	"lua_ls",
	"pyright",
	"ruff",
	"ts_ls",
	"eslint",
	"gopls",
	"clangd",
	"omnisharp",
	"rust_analyzer",
	"tailwindcss",
	"intelephense",
	"djlsp",
})

-- Diagnostic display configuration
local signs = { Error = " ", Warn = " ", Hint = "󰌵 ", Info = " " }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end

vim.diagnostic.config({
  virtual_text = {
    prefix = "●",
    source = "if_many",
  },
  underline = true,
  signs = true,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "if_many",
  },
})
