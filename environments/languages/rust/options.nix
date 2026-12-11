{ lib, ... }:

{
  options.languages.rust = {
    enable = lib.mkEnableOption "Rust development environment";

    version = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "Rust toolchain version.";
    };

    components = lib.mkOption {
      type =lib.types.listOf lib.types.str;
      default = [];
      description = "Additional Rust toolchain components.";
    };

    lsp.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable Rust language server support.";
    };
  };
}
