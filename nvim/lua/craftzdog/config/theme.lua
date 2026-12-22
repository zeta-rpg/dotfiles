-- Follow the active Omarchy theme.
--
-- Omarchy writes a LazyVim-style spec to
-- ~/.local/state/omarchy/current/theme/neovim.lua. This config runs on
-- vim.pack, not lazy.nvim, so interpret that spec directly: make sure the
-- theme plugin is installed, run its setup/init, and apply the colorscheme
-- from the LazyVim entry.
local M = {}

local FALLBACK = "lackluster"

local function state_path(file)
	local state = vim.env.XDG_STATE_HOME or (vim.env.HOME .. "/.local/state")
	return state .. "/omarchy/current/" .. file
end

-- Per-app override: if present, this wins over the Omarchy-generated spec.
local function theme_spec_path()
	local override = vim.env.HOME .. "/.config/nvim/lua/craftzdog/theme-override.lua"
	if vim.fn.filereadable(override) == 1 then
		return override
	end
	return state_path("theme/neovim.lua")
end

local function read_theme_id()
	local ok, lines = pcall(vim.fn.readfile, state_path("theme.generation"))
	if not ok or not lines[1] or lines[1] == "" then
		ok, lines = pcall(vim.fn.readfile, state_path("theme.name"))
	end
	return ok and lines[1] or nil
end

local function normalize(src)
	return (src:gsub("^https?://github%.com/", ""):gsub("%.git$", ""):gsub("/+$", ""))
end

local function find_plugin(repo)
	local want = normalize(repo)
	for _, plugin in ipairs(vim.pack.get()) do
		local src = plugin.spec and plugin.spec.src or ""
		if normalize(src) == want then
			return plugin
		end
	end
end

local function module_name(spec, repo)
	local name = spec.name or repo:match("([^/]+)$") or ""
	return (name:gsub("%.nvim$", ""):gsub("%-nvim$", ""))
end

local function ensure(repo, spec)
	local plugin = find_plugin(repo)
	if plugin and plugin.active then
		return true
	end

	local src = repo:match("^https?://") and repo or ("https://github.com/" .. repo)
	-- Reuse the name a plugin was installed under (for example a name from a
	-- previous session's lockfile) instead of creating a second copy.
	local name = plugin and plugin.spec.name or spec.name
	local version = spec.version or spec.branch or (plugin and plugin.spec.version)
	local ok = pcall(vim.pack.add, {
		{
			src = src,
			name = name,
			version = version,
		},
	}, { confirm = false })
	if not ok then
		vim.notify(("Omarchy theme: could not install %s"):format(repo), vim.log.levels.WARN)
	end
	return ok
end

local function configure(spec, name)
	local ok, plugin = pcall(require, name)
	if not ok then
		return
	end
	if type(spec.opts) == "table" and type(plugin.setup) == "function" then
		pcall(plugin.setup, spec.opts)
	end
end

function M.apply()
	local colorscheme
	local chunk = loadfile(theme_spec_path())
	local ok, specs = pcall(chunk or function()
		return nil
	end)
	if not ok or type(specs) ~= "table" then
		specs = {}
	end

	for _, spec in ipairs(specs) do
		if type(spec) == "table" and type(spec[1]) == "string" then
			local repo = spec[1]
			if repo == "LazyVim/LazyVim" then
				colorscheme = spec.opts and spec.opts.colorscheme
			else
				local name = module_name(spec, repo)
				if name ~= "" and ensure(repo, spec) then
					if type(spec.init) == "function" then
						pcall(spec.init)
					end
					configure(spec, name)
				end
			end
		end
	end

	local applied = false
	if type(colorscheme) == "string" then
		applied = pcall(vim.cmd.colorscheme, colorscheme)
	end
	if not applied and not vim.g.colors_name then
		pcall(vim.cmd.colorscheme, FALLBACK)
	end

	-- At startup plugin/after/transparency.lua runs after this and picks up the
	-- final Cursor highlight. On a live theme change it has to be re-applied
	-- because the colorscheme resets Normal and the gutter groups.
	if vim.v.vim_did_init == 1 then
		require("craftzdog.config.transparency").apply()
	end
end

local last_id = read_theme_id()

vim.api.nvim_create_autocmd("FocusGained", {
	group = vim.api.nvim_create_augroup("OmarchyTheme", { clear = true }),
	callback = function()
		local id = read_theme_id()
		if id and id ~= last_id then
			last_id = id
			vim.schedule(M.apply)
		end
	end,
})

vim.api.nvim_create_user_command("OmarchyThemeReload", function()
	last_id = read_theme_id()
	M.apply()
end, { desc = "Reapply the active Omarchy theme" })

return M
