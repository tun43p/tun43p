local M = {}

M.spec = { src = "https://github.com/mfussenegger/nvim-lint" }

function M.config()
	local lint = require("lint")

	lint.linters_by_ft = {
		go = { "golangcilint" },
		-- json linting handled by jsonls LSP
		javascript = { "eslint_d" },
		javascriptreact = { "eslint_d" },
		-- lua = { "luacheck" },
		markdown = { "markdownlint" },
		-- python linting handled by ruff LSP
		typescript = { "eslint_d" },
		typescriptreact = { "eslint_d" },
		-- yaml linting handled by yamlls LSP
	}

	local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

	-- FileChangedShellPost: :checktime reloaded a file edited outside Neovim (Claude), the old diagnostics are stale
	vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave", "FileChangedShellPost" }, {
		group = lint_augroup,
		callback = function()
			lint.try_lint()
		end,
	})
end

return M
