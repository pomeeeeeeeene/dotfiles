{ rustOverlay }:

{
  pkgs,
  projectRoot,
  modules,
}:

let
  lib = pkgs.lib;

  evaluated = lib.evalModules {
    specialArgs = {
      inherit pkgs projectRoot rustOverlay;
    };

    modules = [
      ./core
      ./languages
    ] ++ modules;
  };

  env = evaluated.config.environment;
in
pkgs.mkShell {
  packages = lib.unique env.packages;
  buildInputs = lib.unique env.buildInputs;

  inherit (env) env shellHook;
}
