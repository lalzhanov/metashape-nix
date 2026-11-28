{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
            problems.handlers = {
              "gtk+".broken = "ignore"; # TODO submit a ticket to migrate crash reporter to a newer GTK
            };
          };
        };
      in
      {
        packages = rec {
          metashape = pkgs.callPackage ./package.nix { pro = false; };
          metashape-pro = pkgs.callPackage ./package.nix { pro = true; };
          default = metashape;
        };
      }
    );
}
