{ pkgs }:

{
  # 1. Neovim Plugins (Fetched immutably from nixpkgs)
  plugins = with pkgs.vimPlugins; [
    # UI & Theme
    catppuccin-nvim
    lualine-nvim
    nvim-web-devicons
    
    # Navigation
    telescope-nvim
    plenary-nvim
    oil-nvim

    # Syntax Highlighting
    nvim-treesitter.withAllGrammars

    # LSP & Autocompletion
    nvim-lspconfig
    nvim-cmp
    cmp-nvim-lsp
    luasnip

    # Git & Quality of Life
    gitsigns-nvim
    which-key-nvim
  ];

  # 2. System Tools (Injected into Neovim's private PATH)
  # These are the actual binaries that power your editor.
  tools = with pkgs; [
    ripgrep    # Required for Telescope live_grep
    fd         # Required for Telescope find_files
    nil        # Nix Language Server
    pyright    # Python Language Server
    fortls     # Fortran Language Server
  ];
}
