local M = {}

M.spec = { src = "https://github.com/MagicDuck/grug-far.nvim" }

function M.config()
	vim.keymap.set("n", "<leader>fR", "<cmd>GrugFar<cr>", { desc = "Find and replace (project)" })
end

return M
