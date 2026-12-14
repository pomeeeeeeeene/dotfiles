{
  dotfilesRoot,
  projectRoot,
  languages,
}:

let
  dotfiles = builtins.getFlake "path:${dotfilesRoot}";

  pkgs = dotfiles.inputs.nixpkgs.legacyPackages.${builtins.currentSystem};

  languageNames = pkgs.lib.splitString " " languages;

  languageConfig = builtins.listToAttrs (
    map (name: {
      inherit name;
      value.enable = true;
    }) languageNames
  );
in
dotfiles.lib.mkEnvironment {
  inherit pkgs;

  projectRoot = builtins.toPath projectRoot;

  modules = [
    {
      languages = languageConfig;
    }
  ];
}
