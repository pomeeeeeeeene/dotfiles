{ lib, ... }:

{
  options.environment = {
    packages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [];
      description = "Packages available in the development environment.";
    };

    buildInputs = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [];
      description = "Build dependencies required by the project.";
    };

    env = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = {};
      description = "Environment variables for the developent environment.";
    };

    shellHook = lib.mkOption {
      type = lib.types.lines;
      default = "";
      description = "Shell commands executed when entering the development environment.";
    };
  };
}

