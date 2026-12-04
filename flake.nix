# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.11";
    impermanence.url = "github:nix-community/impermanence";
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager-unstable = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager-stable = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    sops-nix-unstable = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix-stable = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };
    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-avf = {
      url = "github:yvt/nixos-avf/android-17";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };
  };
  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-stable,
      lanzaboote,
      impermanence,
      sops-nix-stable,
      sops-nix-unstable,
      home-manager-stable,
      home-manager-unstable,
      bootvine,
      nixos-avf,
    }:
    let
      system = "x86_64-linux";
      specialArgs = {
        inherit inputs;
        hagezi_pro = ./misc/hagezi_pro;
      };
      sharedModules = [
        impermanence.nixosModules.impermanence
        sops-nix-unstable.nixosModules.sops
        home-manager-unstable.nixosModules.home-manager
        bootvine.nixosModules.bootvine
        ./nixfiles.nix
      ];
      mercuryModules = sharedModules ++ [
        "${nixpkgs-stable}/nixos/modules/profiles/minimal.nix"
        "${nixpkgs-stable}/nixos/modules/profiles/headless.nix"

        ./hosts/mercury
        ./modules/boot/grub2.nix
        ./modules/services/qbittorrent.nix
        ./modules/services/slskd.nix
      ];
    in
    {
      nixosConfigurations = {
        apollo = nixpkgs.lib.nixosSystem {
          inherit system;
          inherit specialArgs;
          modules = sharedModules ++ [
            lanzaboote.nixosModules.lanzaboote
            ./hosts/apollo
            ./modules/boot/systemd.nix
          ];
        };
        saturn = nixpkgs.lib.nixosSystem {
          inherit system;
          inherit specialArgs;
          modules = sharedModules ++ [
            lanzaboote.nixosModules.lanzaboote
            ./hosts/saturn
            ./modules/boot/systemd.nix
          ];
        };
        mercury = nixpkgs-stable.lib.nixosSystem {
          inherit system;
          modules = mercuryModules;
        };
        mercury-mirror = nixpkgs-stable.lib.nixosSystem {
          inherit system;
          modules = mercuryModules ++ [ ./hosts/mercury-mirror ];
        };
        moon = nixpkgs-stable.lib.nixosSystem {
          system = "aarch64-linux";
          modules = sharedModules ++ [
            nixos-avf.nixosModules.avf
            ./hosts/moon
          ];
        };
      };
    };
}
