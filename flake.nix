{
  description = "PrimaMateria's neovim editions flake";

  outputs = {
    self,
    nixpkgs,
    utils,
    haumea,
    neovimNightlyOverlay,
    neovim-nix-utils,
    plugin-lsplens,
    plugin-tiny-glimmer-nvim,
    plugin-typescript-tools-nvim,
    plugin-resolve-nvim,
    plugin-rsvp-nvim,
    plugin-tts-nvim,
    plugin-atlas-nvim,
    ...
  }:
    utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {
          inherit system;
          config = {allowUnfree = true;};
          overlays = [neovimNightlyOverlay.overlays.default];
        };
        neovimNixLib = neovim-nix-utils.lib.${system};
      in (haumea.lib.load {
        src = ./src;
        inputs = {
          inherit pkgs;
          inherit neovimNixLib;
          inherit (pkgs.lib) debug;
          extraPlugins = {
            inherit
              plugin-lsplens
              plugin-tiny-glimmer-nvim
              plugin-typescript-tools-nvim
              plugin-resolve-nvim
              plugin-rsvp-nvim
              plugin-tts-nvim
              plugin-atlas-nvim
              ;
          };
        };
        transformer = haumea.lib.transformers.liftDefault;
      })
    );

  inputs = {
    nixpkgs.url = "nixpkgs"; # registry -> nixos-hive's locked rev
    utils.url = "github:numtide/flake-utils";
    haumea = {
      url = "github:nix-community/haumea";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    neovim-nix-utils = {
      url = "github:PrimaMateria/neovim-nix-utils";
      # url = "/home/primamateria/dev/neovim-nix-utils/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  inputs = {
    neovimNightlyOverlay = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  inputs = {
    plugin-lsplens = {
      url = "github:VidocqH/lsp-lens.nvim";
      flake = false;
    };
    plugin-tiny-glimmer-nvim = {
      url = "github:rachartier/tiny-glimmer.nvim";
      flake = false;
    };
    plugin-typescript-tools-nvim = {
      url = "github:pmizio/typescript-tools.nvim";
      flake = false;
    };
    plugin-resolve-nvim = {
      url = "github:spacedentist/resolve.nvim";
      flake = false;
    };
    plugin-rsvp-nvim = {
      url = "github:PrimaMateria/rsvp.nvim";
      # url = "/home/primamateria/dev/rsvp.nvim";
      flake = false;
    };
    plugin-tts-nvim = {
      url = "github:chriswritescode-dev/tts.nvim";
      flake = false;
    };
    plugin-atlas-nvim = {
      url = "github:emrearmagan/atlas.nvim";
      flake = false;
    };
  };
}
