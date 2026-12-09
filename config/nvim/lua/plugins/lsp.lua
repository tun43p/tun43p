local M = {}

M.spec = {
	{ src = "https://github.com/williamboman/mason.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
}

function M.config()
	-- Custom filetypes for LSP servers (silences "Unknown filetype" warnings)
	vim.filetype.add({
		filename = {
			["docker-compose.yaml"] = "yaml.docker-compose",
			["docker-compose.yml"] = "yaml.docker-compose",
			["compose.yaml"] = "yaml.docker-compose",
			["compose.yml"] = "yaml.docker-compose",
			[".gitlab-ci.yml"] = "yaml.gitlab",
		},
		pattern = {
			[".*/templates/.*%.ya?ml"] = "yaml.helm-values",
			[".*/values%.ya?ml"] = "yaml.helm-values",
		},
		extension = {
			mdx = "markdown.mdx",
		},
	})

	require("mason").setup({})

	vim.lsp.config("lua_ls", {
		settings = {
			Lua = {
				diagnostics = { globals = { "hs", "vim" } },
			},
		},
	})

	vim.lsp.config("ts_ls", {
		init_options = {
			preferences = {
				includeInlayParameterNameHints = "all",
				includeInlayFunctionParameterTypeHints = true,
				includeInlayVariableTypeHints = true,
				includeInlayPropertyDeclarationTypeHints = true,
				includeInlayFunctionLikeReturnTypeHints = true,
				includeInlayEnumMemberValueHints = true,
			},
		},
	})

	-- sourcekit-lsp ships with Xcode; clangd keeps C/C++/Obj-C
	vim.lsp.config("sourcekit", { filetypes = { "swift" } })

	-- installed by mason-tool-installer (plugins/conform.lua): keep both lists in sync
	vim.lsp.enable({
		"astro",
		"bashls",
		"clangd",
		"cmake",
		"dockerls",
		"docker_compose_language_service",
		"gopls",
		"jsonls",
		"lua_ls",
		"marksman",
		"pyright",
		"ruff",
		"rust_analyzer",
		"sourcekit",
		"ts_ls",
		"yamlls",
		"zls",
	})

	-- the rest is built in: grr references, gri implementation, grt type definition, gra code action, grn rename,
	-- gO document symbols, K hover, <C-s> signature help (insert)
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "LSP Goto Definition" })
	vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Show Line Diagnostics" })
	vim.keymap.set("n", "[d", function()
		vim.diagnostic.jump({ count = -1, float = true })
	end, { desc = "Previous Diagnostic" })
	vim.keymap.set("n", "]d", function()
		vim.diagnostic.jump({ count = 1, float = true })
	end, { desc = "Next Diagnostic" })

	vim.diagnostic.config({
		virtual_text = true,
		signs = true,
		underline = true,
		update_in_insert = true,
		severity_sort = true,
		float = {
			focusable = true,
			style = "minimal",
			border = "rounded",
			source = "always",
			header = "",
			prefix = "",
		},
	})

	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("UserLspConfig", {}),
		callback = function(ev)
			local client = vim.lsp.get_client_by_id(ev.data.client_id)
			if client and client:supports_method("textDocument/inlayHint") then
				vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
			end

			-- built-in completion: opens on the server's trigger characters (e.g. "."), <C-y> accepts
			if client and client:supports_method("textDocument/completion") then
				vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
			end
		end,
	})
end

return M
