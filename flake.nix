{
  description = "Neovim Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }: 
    # This loop generates a package for Linux, Mac, ARM, and Intel automatically
    flake-utils.lib.eachDefaultSystem (system:
      let
        # Initialize pkgs with unfree software allowed (just in case you add Copilot later)
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        
        # Import our separated dependencies
        deps = import ./packages.nix { inherit pkgs; };
        
        # Build the Neovim derivation
        myNeovim = pkgs.wrapNeovim pkgs.neovim-unwrapped {
          configure = {
            # Inject our Lua configuration
            customRC = ''
              set rtp+=${./.}
              luafile ${./init.lua}
            '';

            # Load the plugins from packages.nix
            packages.all.start = deps.plugins;
          };
          
          # Inject the system tools from packages.nix into Neovim's PATH
          extraMakeWrapperArgs = ''--prefix PATH : "${pkgs.lib.makeBinPath deps.tools}"'';
        };
      in {
        # 'nix build' or Home Manager installation target
        packages.default = myNeovim;
        
        # 'nix run .' target
        apps.default = {
          type = "app";
          program = "${myNeovim}/bin/nvim";
        };
      }
    );
}
