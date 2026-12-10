local M = {}

M.spec = {
	{ src = "https://github.com/stevearc/conform.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
}

function M.config()
	require("mason-tool-installer").setup({
		ensure_installed = {
			-- Formatters
			"prettierd",
			"stylua",
			"gofumpt",
			"ruff",
			"shfmt",

			-- Linters
			"eslint_d",
			"shellcheck", -- read by bash-language-server
			"golangci-lint",
			"markdownlint",

			-- Language servers (enabled in plugins/lsp.lua; ruff is listed above)
			"bash-language-server",
			"clangd",
			"css-lsp",
			"docker-compose-language-service",
			"dockerfile-language-server",
			"gopls",
			"html-lsp",
			"json-lsp",
			"lua-language-server",
			"marksman",
			"pyright",
			"rust-analyzer",
			"taplo",
			"typescript-language-server",
			"yaml-language-server",
			"zls",
		},
		auto_update = false,
		run_on_start = true,
	})

	require("conform").setup({
		formatters_by_ft = {
			bash = { "shfmt" },
			css = { "prettierd" },
			go = { "gofumpt" },
			html = { "prettierd" },
			json = { "prettierd" },
			javascript = { "prettierd" },
			javascriptreact = { "prettierd" },
			lua = { "stylua" },
			markdown = { "prettierd" },
			python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
			sh = { "shfmt" },
			swift = { "swift" },
			typescript = { "prettierd" },
			typescriptreact = { "prettierd" },
			yaml = { "prettierd" },
		},
		-- not listed above, formatted by their LSP: c (clangd, reads .clang-format), rust (rustfmt), zig (zig fmt), toml (taplo), dockerfile
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
	})

	-- same formatters as on save
	vim.keymap.set("n", "<leader>pf", function()
		require("conform").format({ async = true, lsp_format = "fallback" })
	end, { desc = "Format" })
end

return M
