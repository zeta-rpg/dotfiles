gh = function(x)
	return "https://github.com/" .. x
end

vim.pack.add({
	-- UI
	{ src = gh("slugbyte/lackluster.nvim") },
	{ src = gh("nvim-mini/mini.icons") },
	{ src = gh("folke/snacks.nvim") },
	{ src = gh("folke/trouble.nvim") },
	{ src = gh("nvim-lualine/lualine.nvim") },
	{ src = gh("b0o/incline.nvim") },
	{ src = gh("esmuellert/codediff.nvim") },
	{ src = gh("rachartier/tiny-cmdline.nvim") },
	-- Editor
	{ src = gh("stevearc/conform.nvim") },
	{ src = gh("nvim-treesitter/nvim-treesitter") },
	{ src = gh("nvim-mini/mini.pairs") },
	{ src = gh("craftzdog/mini.diff"), version = "feat/grouping" },
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("^1") },
	{ src = gh("folke/todo-comments.nvim") },
	{ src = gh("folke/which-key.nvim") },
	{ src = gh("lewis6991/gitsigns.nvim") },
	{ src = gh("nvim-treesitter/nvim-treesitter-context") },
	{ src = gh("MeanderingProgrammer/render-markdown.nvim") },
	{ src = gh("echasnovski/mini.nvim") },
	{ src = gh("linrongbin16/gitlinker.nvim") },
	{ src = gh("brenoprata10/nvim-highlight-colors") },
	-- LSP
	{ src = gh("neovim/nvim-lspconfig") },
	{ src = gh("mason-org/mason.nvim") },
	{ src = gh("WhoIsSethDaniel/mason-tool-installer.nvim") },
	-- File explorer
	{ src = gh("nvim-lua/plenary.nvim") },
	{ src = gh("MunifTanjim/nui.nvim") },
	{ src = gh("nvim-neo-tree/neo-tree.nvim") },
	-- Cursor animation
	{ src = gh("sphamba/smear-cursor.nvim") },
	-- Util
	{ src = gh("stevearc/oil.nvim") },
	{ src = gh("zbirenbaum/copilot.lua") },
	{ src = gh("obsidian-nvim/obsidian.nvim") },
	{ src = gh("christoomey/vim-tmux-navigator") },
})

if #vim.api.nvim_get_runtime_file("lua/craftzdog/plugins/local.lua", false) > 0 then
	require("craftzdog.plugins.local")
end

require("craftzdog.plugins.ui")
require("craftzdog.plugins.smear")
require("craftzdog.plugins.neo-tree")
require("craftzdog.plugins.treesitter")
require("craftzdog.plugins.editor")
require("craftzdog.plugins.lsp")
require("craftzdog.plugins.util")
require("craftzdog.plugins.keymaps")
require("craftzdog.plugins.obsidian")
require("craftzdog.plugins.which-key")
require("craftzdog.plugins.treesitter-context")
require("craftzdog.plugins.render-markdown")
require("craftzdog.plugins.mini-surround")
require("craftzdog.plugins.trouble")
require("craftzdog.plugins.tmux-navigator")
