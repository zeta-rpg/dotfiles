# Neovim config

Configuración personal basada en la de craftzdog, usando el gestor de plugins
nativo `vim.pack` de Neovim 0.12 (no LazyVim).

- `init.lua` carga `lua/craftzdog/`.
- El tema sigue al tema activo de Omarchy: `lua/craftzdog/config/theme.lua` lee
  `~/.local/state/omarchy/current/theme/neovim.lua`, instala el plugin del tema
  si hace falta y aplica su colorscheme. Se reaplica al recuperar el foco o con
  `:OmarchyThemeReload`.
- `plugin/after/transparency.lua` mantiene transparentes los fondos.
- Los LSP se configuran en `after/lsp/`.
- Los plugins y sus revisiones están en `nvim-pack-lock.json`.

El árbol antiguo de LazyVim/Omarchy se archivó en
`~/.local/state/nvim/lazyvim-backup-*.tar.gz`.
