local M = {}

M.spec = { src = "https://github.com/nvim-treesitter/nvim-treesitter-context" }

function M.config()
	-- sticky scroll: at most 5 lines of context, like VSCode
	require("treesitter-context").setup({ max_lines = 5 })
end

return M
