{
  description = "Simple and tiny image viewer based on OpenGL";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }: flake-utils.lib.eachDefaultSystem (system:
  let
    pkgs = nixpkgs.legacyPackages.${system};
    lib = nixpkgs.lib;
  in {
    packages.default = pkgs.callPackage ./default.nix {
      src = self.outPath;
      version = "3.3.2";
    };
    apps.default = {
      type = "app";
      program = lib.toString (lib.getExe self.packages.${system}.default);
    };
  });
}
