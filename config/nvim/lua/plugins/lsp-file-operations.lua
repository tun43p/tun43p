local M = {}

M.spec = { src = "https://github.com/antosha417/nvim-lsp-file-operations" }

function M.config()
	-- renaming or moving a file in neo-tree updates its imports through the language server
	require("lsp-file-operations").setup()
	vim.lsp.config("*", { capabilities = require("lsp-file-operations").default_capabilities() })
end

return M
