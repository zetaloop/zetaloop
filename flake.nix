{
  description = "Zetaloop packages";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.ejfkdev = {
    url = "github:ejfkdev/release-automation";
    flake = false;
  };

  outputs =
    { nixpkgs, ejfkdev, ... }:
    {
      lib.pypi = import ./pkgs/nix-pypi/wheels.nix nixpkgs.lib;
      nixosModules.pypi = import ./modules/pypi.nix;
      nixosModules.overcast = import ./modules/overcast.nix;
      overlays.latest = import ./overlays/latest.nix;
      packages =
        nixpkgs.lib.genAttrs
          [
            "x86_64-linux"
            "aarch64-linux"
          ]
          (
            system:
            let
              pkgs = import nixpkgs {
                inherit system;
                config.allowUnfree = true;
              };
              mkFont = pkgs.callPackage ./pkgs/font.nix { };
              fonts =
                nixpkgs.lib.mapAttrs'
                  (
                    filename: _:
                    nixpkgs.lib.nameValuePair (nixpkgs.lib.removeSuffix ".nix" filename) (
                      pkgs.callPackage (./pkgs/fonts + "/${filename}") { inherit mkFont; }
                    )
                  )
                  (
                    nixpkgs.lib.filterAttrs (
                      filename: type: type == "regular" && nixpkgs.lib.hasSuffix ".nix" filename
                    ) (builtins.readDir ./pkgs/fonts)
                  );
              tools = pkgs.callPackages ./pkgs/ejfkdev.nix { inherit ejfkdev; };
              packages =
                fonts
                // tools
                // {
                  buoy = pkgs.callPackage ./pkgs/buoy.nix { };
                  codex = pkgs.callPackage ./pkgs/codex.nix { };
                  cpp2il = pkgs.callPackage ./pkgs/cpp2il.nix { };
                  detect-it-easy = pkgs.callPackage ./pkgs/detect-it-easy.nix { };
                  font-all = pkgs.symlinkJoin {
                    name = "font-all";
                    paths = builtins.attrValues fonts;
                  };
                  freedomharbor = pkgs.callPackage ./pkgs/freedomharbor.nix { };
                  ilspy = pkgs.callPackage ./pkgs/ilspy.nix { };
                  ilspycmd = pkgs.callPackage ./pkgs/ilspycmd.nix { };
                  nix-pypi = pkgs.callPackage ./pkgs/nix-pypi { };
                  overcast = pkgs.callPackage ./pkgs/overcast.nix { };
                  pnpm = pkgs.callPackage ./pkgs/pnpm.nix { };
                };
            in
            nixpkgs.lib.filterAttrs (
              _: package: nixpkgs.lib.meta.availableOn pkgs.stdenv.hostPlatform package
            ) packages
          );
    };
}
