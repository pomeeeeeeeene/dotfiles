{
  lib,
  pkgs,
  config,
  projectRoot,
  rustOverlay,
  ...
}:

let
  cfg = config.languages.rust;

  rustPkgs = pkgs.extend rustOverlay;

  toolchainFile = projectRoot + "/rust-toolchain.toml";

  fileConfig =
    if builtins.pathExists toolchainFile then
      (builtins.fromTOML (builtins.readFile toolchainFile)).toolchain
    else
      {};

    fileVersion = fileConfig.channel or null;

    version =
      if cfg.version != null && fileVersion != null
        && cfg.version != fileVersion then
        throw "Rust toolchain version conflict: NIX=${cfg.version}, rust-toolchain.toml=${fileVersion}"
      else if cfg.version != null then
        cfg.version
      else if fileVersion != null then
        fileVersion
      else
        "stable";

    components = lib.unique (
      (fileConfig.components or [])
      ++ cfg.components
      ++ lib.optionals cfg.lsp.enable [
        "rust-analyzer"
        "rust-src"
      ]
    );

    toolchain = rustPkgs.rust-bin.fromRustupToolchain (
      fileConfig // {
        channel = version;
        profile = fileConfig.profile or "minimal";
        inherit components;
      }
    );
  in
  {
    config = lib.mkIf cfg.enable {
      environment.packages = [
        toolchain
      ];
    };
  }
