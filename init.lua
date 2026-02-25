-- ============================================================================
-- NEOVIM ENTRY POINT
-- ============================================================================

-- 1. Load Core Settings first
-- (We load these first so things like the <leader> key are set before plugins load)
require('core.options')
require('core.keymaps')

-- 2. Load Plugins
require('plugins.catppuccin')
require('plugins.ui')          -- We'll put Lualine, Which-key, and Gitsigns in here
require('plugins.oil')
require('plugins.telescope')
require('plugins.treesitter')
require('plugins.lsp')
require('plugins.cmp')
