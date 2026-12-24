{ config, pkgs, ... }:
let
  plugin = pkgs.callPackage ../pkgs/nix-pypi { nix = config.nix.package; };
in
{
  nix.settings.plugin-files = [ "${plugin}/lib/nix-pypi.so" ];
}
