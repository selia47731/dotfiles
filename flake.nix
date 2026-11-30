{
  description = "selia's dotfiles flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{
    self,
    nixpkgs,
    nix-darwin,
    home-manager,
    nix-homebrew,
    ...
  }:
    let
      hosts = {
        mac = {
          hostPlatform = "aarch64-darwin";
          user = "selia";
          hostname = "selia";
          homeDirectory = "/Users/selia";
        };

        nixos-arm64 = {
          system = "aarch64-linux";
          user = "selia";
          hostname = "nixos-arm64";
          homeDirectory = "/home/selia";
        };

      	nixos-x86-64 = {
      	  system = "x86_64-linux";
      	  user = "selia";
      	  hostname = "nixos";
      	  homeDirectory = "/home/selia";
      	};
      };
    mkDarwin = host: nix-darwin.lib.darwinSystem {
      specialArgs = {
        inherit self;
        inherit (host) user hostPlatform homeDirectory;
      };

      modules = [
        ./nix-darwin

        home-manager.darwinModules.home-manager
        {
          home-manager.extraSpecialArgs = {
            inherit self;
            inherit (host) user hostPlatform homeDirectory;
          };
        }

        nix-homebrew.darwinModules.nix-homebrew
      ];
    };
    in {
      darwinConfigurations = {
        ${hosts.mac.hostname} = mkDarwin hosts.mac;
      };

      nixosConfigurations.${hosts.nixos-arm64.hostname} =
        nixpkgs.lib.nixosSystem {
          system = hosts.nixos-arm64.system;

          specialArgs = {
            inherit self;
            inherit (hosts.nixos-arm64) user system homeDirectory;
            hostPlatform = hosts.nixos-arm64.system;
          };

          modules = [
            ./nixos/arm64/configuration.nix

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;

                extraSpecialArgs = {
                  inherit self inputs;
                  inherit (hosts.nixos-arm64) user hostname homeDirectory;
                  hostPlatform = hosts.nixos-arm64.system;
                };

                users.${hosts.nixos-arm64.user} =
                  import ./home-manager/home.nix;
              };
            }
          ];
        };

      nixosConfigurations.${hosts.nixos-x86-64.hostname} =
        nixpkgs.lib.nixosSystem {
          system = hosts.nixos-x86-64.system;

          specialArgs = {
            inherit self;
            inherit (hosts.nixos-x86-64) user system homeDirectory;
            hostPlatform = hosts.nixos-x86-64.system;
          };

          modules = [
            ./nixos/x86-64/configuration.nix

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;

                extraSpecialArgs = {
                  inherit self inputs;
                  inherit (hosts.nixos-x86-64) user hostname homeDirectory;
                  hostPlatform = hosts.nixos-x86-64.system;
                };

                users.${hosts.nixos-x86-64.user} =
                  import ./home-manager/home.nix;
              };
            }
          ];
        };
    };
}
