# NvimFlake

A hyper-portable, lightning-fast Neovim configuration built with Nix and Lua. 
Powered by `lazy.nvim` philosophy, Catppuccin, and native LSP.

## ⌨️ Keybindings

**Leader Key:** `Space`

### General & Window Management
| Keys | Action |
| :--- | :--- |
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>h` | Clear search highlights |
| `<C-h>` | Go to Left Window |
| `<C-j>` | Go to Lower Window |
| `<C-k>` | Go to Upper Window |
| `<C-l>` | Go to Right Window |
| `<leader>sv` | Split window vertically |
| `<leader>sh` | Split window horizontally |
| `<leader>sx` | Close current split |

### Navigation (Telescope & Oil)
| Keys | Action |
| :--- | :--- |
| `<leader>ff` | Fuzzy find files |
| `<leader>fs` | Find string/text (live grep) |
| `<leader>fc` | Find string under cursor |
| `<leader>fb` | Find active buffers |
| `-` | Open parent directory (Oil) |
| `<leader>e` | Open file explorer (Oil) |

### Git (Gitsigns)
| Keys | Action |
| :--- | :--- |
| `<leader>gp` | Preview git hunk (floating window) |
| `<leader>gb` | Git blame line |
| `<leader>gd` | Git diff against index |

### Language Intelligence (LSP)
*Note: These shortcuts only activate when a language server (like Python, Nix, or Fortran) is attached to the current file.*

| Keys | Action |
| :--- | :--- |
| `gD` | Go to Declaration |
| `gd` | Go to Definition |
| `K` | Hover Documentation |
| `gi` | Go to Implementation |
| `gr` | Show References (Opens in Telescope) |
| `<leader>rn` | Rename variable everywhere |
| `<leader>ca` | Code Actions (Quick fixes) |
| `<leader>d` | Show error details in popup |

### Autocompletion (Insert Mode)
| Keys | Action |
| :--- | :--- |
| `<C-j>` / `<Down>` | Next suggestion |
| `<C-k>` / `<Up>` | Previous suggestion |
| `<C-f>` | Scroll documentation down |
| `<C-b>` | Scroll documentation up |
| `<C-Space>` | Manually trigger completion menu |
| `<C-e>` | Close menu without choosing |
| `Enter` | Confirm selection |
