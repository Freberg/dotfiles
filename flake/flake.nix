{
  description = "A flake for my development environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      nixos-wsl,
      home-manager,
      ...
    }:
    let
      username = "freberg";

      mkUnstable = pkgs: import nixpkgs-unstable {
          inherit (pkgs) system config;
      };

      mkNixosSystem = { system, hostname, isDesktop, extraSpecialArgs ? { } }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit username; } // extraSpecialArgs;
          modules = [
            ./hosts/${hostname}
            home-manager.nixosModules.home-manager
            ({ pkgs, ... }: {
              _module.args.pkgsUnstable = mkUnstable pkgs;
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = {
                inherit username isDesktop;
                pkgsUnstable = mkUnstable pkgs;
              };
              nix.settings = {
                extra-substituters = [
                  "https://cache.nixos-cuda.org"
                ];
                extra-trusted-public-keys = [
                  "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
                ];
              };
            })
          ];
        };
    in
    {
      nixosConfigurations = {
        dellXps = mkNixosSystem {
          system = "x86_64-linux";
          hostname = "dell-xps";
          isDesktop = true;
        };

        wsl = mkNixosSystem {
          system = "x86_64-linux";
          hostname = "wsl";
          isDesktop = false;
          extraSpecialArgs = {
            wsl-module = nixos-wsl.nixosModules.default;
          };
        };
      };
    };
}
