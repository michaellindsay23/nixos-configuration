{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    hyprland.url = "github:hyprwm/Hyprland";

    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };

    zen-browser.url = "github:youwen5/zen-browser-flake";

    hyprdynamicmonitors.url = "github:fiffeek/hyprdynamicmonitors";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caelestia-shell.url = "github:caelestia-dots/shell";
    caelestia-cli.url = "github:caelestia-dots/cli";

    nixvim-config.url = "github:michaellindsay23/nixvim-config";

    spicetify.url = "github:Gerg-L/spicetify-nix";

    dw-proton-nix = {
      url = "github:Shochraos/custom-proton-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs @ { 
    self, 
    nixpkgs,
    hyprland,
    zen-browser,
    hyprdynamicmonitors,
    home-manager,
    caelestia-shell,
    caelestia-cli,
    nixvim-config,
    spicetify,
    dw-proton-nix,
    nix-index-database,
    ... 
  }:
  let
    username = "michael-lindsay";
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations = {
      laptop = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          ./hosts/laptop
        ];
        specialArgs = {
          host = "laptop";
          inherit self inputs username system;
        };
      };

      laptop-gaming = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          ./hosts/laptop-gaming
          ./modules/gaming
        ];
        specialArgs = {
          host = "laptop-gaming";
          inherit self inputs username system;
        };
      };

      desktop = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          ./hosts/desktop
          ./modules/gaming
        ];
        specialArgs = {
          host = "desktop";
          inherit self inputs username system;
        };
      };
    };
  };
}
