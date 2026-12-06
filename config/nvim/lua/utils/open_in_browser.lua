-- git@host:owner/repo.git, ssh://git@host/owner/repo.git or https://host/owner/repo.git -> https://host/owner/repo
local function remote_to_url(remote)
	local url = remote:gsub("%.git$", ""):gsub("^ssh://git@", "https://"):gsub("^git@([^:]+):", "https://%1/")
	return url
end

-- Open the current file, at the cursor line or visual range, on its git remote.
-- shortcut: GitHub URL format only, add a per-host format if GitLab or Bitbucket links are needed
local function open_in_browser()
	local file = vim.api.nvim_buf_get_name(0)
	local root = vim.fs.root(file, ".git")
	if not root then
		vim.notify("Not in a git repository", vim.log.levels.WARN)
		return
	end

	local function git(...)
		return vim.trim(vim.system({ "git", "-C", root, ... }, { text = true }):wait().stdout or "")
	end

	local first, last = vim.fn.line("v"), vim.fn.line(".")
	if first > last then
		first, last = last, first
	end
	local lines = first == last and ("#L" .. first) or ("#L" .. first .. "-L" .. last)

	vim.ui.open(
		("%s/blob/%s/%s%s"):format(
			remote_to_url(git("remote", "get-url", "origin")),
			git("rev-parse", "HEAD"),
			vim.fs.relpath(root, file),
			lines
		)
	)
end

return { open_in_browser = open_in_browser, remote_to_url = remote_to_url }
