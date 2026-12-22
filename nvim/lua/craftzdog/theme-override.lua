-- Per-app Neovim theme override: Zeta Quest (colorscheme del canal).
-- Lo usa craftzdog/config/theme.lua en lugar del spec que genera Omarchy.
-- El colorscheme vive en ~/.config/nvim/colors/zeta-quest.lua (sin plugin).
-- Backup del override anterior (solarized-osaka): ~/.local/state/zeta-quest-backup-*/
return {
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "zeta-quest",
		},
	},
}
