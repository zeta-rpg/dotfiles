-- File explorer
require("neo-tree").setup({
	close_if_last_window = true,
	popup_border_style = "rounded",
	enable_git_status = true,
	enable_diagnostics = true,
	filesystem = {
		filtered_items = {
			visible = false,
			hide_dotfiles = false,
			hide_gitignored = true,
		},
		follow_current_file = { enabled = true },
		-- Oil is the default file explorer, so don't let Neo-tree fight it.
		hijack_netrw_behavior = "disabled",
	},
	window = {
		width = 32,
	},
	default_component_configs = {
		indent = { with_expanders = true },
		icon = {
			folder_closed = "",
			folder_open = "",
			folder_empty = "󰉖",
		},
	},
})

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Explorador de archivos (Neo-tree)" })
vim.keymap.set("n", "<leader>E", "<cmd>Neotree reveal<cr>", { desc = "Revelar archivo en Neo-tree" })
