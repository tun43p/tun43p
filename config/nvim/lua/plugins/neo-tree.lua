local M = {}

M.spec = {
	src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
	version = "v3.x",
}

function M.config()
	-- file nesting: generated and related files fold under their main file
	local nesting_rules = {
		ts = { pattern = "(.+)%.ts$", files = { "%1.js" } },
		js = { pattern = "(.+)%.js$", files = { "%1.js.map", "%1.min.js", "%1.d.ts" } },
		jsx = { pattern = "(.+)%.jsx$", files = { "%1.js" } },
		tsx = { pattern = "(.+)%.tsx$", files = { "%1.ts" } },
		tsconfig = { pattern = "^tsconfig%.json$", files = { "tsconfig.*.json" } },
		package = {
			pattern = "^package%.json$",
			files = { "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lockb", "bun.lock" },
		},
		pubspec = {
			pattern = "^pubspec%.yaml$",
			files = {
				"pubspec.lock",
				"pubspec_overrides.yaml",
				".packages",
				".flutter-plugins",
				".flutter-plugins-dependencies",
				".metadata",
			},
		},
		dart = { pattern = "(.+)%.dart$", files = { "%1.g.dart" } },
		cargo = { pattern = "^Cargo%.toml$", files = { "Cargo.lock" } },
	}
	-- database files nest their journal files (foo.db-wal, foo.db-shm, ...)
	for _, ext in ipairs({ "sqlite", "db", "sqlite3", "db3", "sdb", "s3db" }) do
		nesting_rules[ext] = { pattern = "(.+%." .. ext .. ")$", files = { "%1-*" } }
	end

	-- reveal the neo-tree node under the cursor (or, elsewhere, the current file) in Finder
	local function reveal_in_finder()
		local path = vim.api.nvim_buf_get_name(0)
		if vim.bo.filetype == "neo-tree" then
			path = require("neo-tree.sources.manager").get_state_for_window().tree:get_node():get_id()
		end
		vim.system({ "open", "-R", path })
	end

	require("neo-tree").setup({
		-- the default "NC" style draws prompt titles in a NeoTreeTitleBar computed from Normal's background,
		-- which a transparent theme leaves unset: rounded borders like the other floats instead
		popup_border_style = "rounded",
		nesting_rules = nesting_rules,
		sources = { "filesystem", "buffers", "git_status" },
		source_selector = {
			winbar = true,
			sources = {
				{ source = "filesystem", display_name = " Files" },
				{ source = "buffers", display_name = " Buffers" },
				{ source = "git_status", display_name = " Git" },
			},
		},
		filesystem = {
			follow_current_file = { enabled = true },
			use_libuv_file_watcher = true,
			filtered_items = {
				visible = true,
				hide_dotfiles = false,
				hide_gitignored = false,
			},
		},
		window = { position = "left", width = 35, mappings = { ["O"] = reveal_in_finder } },
		default_component_configs = { indent = { with_markers = true } },
	})
	-- files edited outside Neovim (Claude) fire no write event and the git watcher only sees .git: refresh git status like core/settings.lua runs :checktime
	vim.api.nvim_create_autocmd({ "FocusGained", "TermLeave", "CursorHold" }, {
		callback = function()
			local events = require("neo-tree.events")
			events.fire_event(events.GIT_EVENT)
		end,
	})
	vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "File explorer" })
	-- right-click menu entry, same action as O in the tree
	vim.keymap.set("n", "<Plug>(reveal-in-finder)", reveal_in_finder)
	vim.cmd([[nmenu PopUp.Reveal\ in\ Finder <Plug>(reveal-in-finder)]])
end

return M
