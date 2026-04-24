{
  description = "A flake package for involvex/youtube-music-cli";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs = { self, nixpkgs }:
    let
      lib = nixpkgs.lib;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = f:
        lib.genAttrs systems (system:
          f {
            pkgs = import nixpkgs { inherit system; };
            inherit system;
          });
    in {
      packages = forAllSystems ({ pkgs, ... }: rec {
        youtube-music-cli = import ./pkgs/youtube-music-cli.nix { inherit pkgs; };
        default = youtube-music-cli;
      });

      apps = forAllSystems ({ system, ... }: {
        youtube-music-cli = {
          type = "app";
          program = "${self.packages.${system}.youtube-music-cli}/bin/youtube-music-cli";
          meta = {
            description = "Run youtube-music-cli";
          };
        };
        default = self.apps.${system}.youtube-music-cli;
      });

      checks = forAllSystems ({ system, ... }: {
        youtube-music-cli = self.packages.${system}.youtube-music-cli;
      });
    };
}
