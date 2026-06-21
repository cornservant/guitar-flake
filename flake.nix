{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    flake-parts.url = "github:hercules-ci/flake-parts";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      perSystem =
        { pkgs, ... }:
        let
          rust-bin = inputs.rust-overlay.lib.mkRustBin { } pkgs;
        in
        {
          formatter = pkgs.nixfmt;

          packages.default = pkgs.callPackage ./package.nix { };

          devShells.default = pkgs.mkShell {
            nativeBuildInputs = with pkgs; [ pkg-config ];
            buildInputs = with pkgs; [ openssl ];
            packages = [
              (rust-bin.stable.latest.default.override {
                extensions = [
                  "rust-analyzer"
                  "rust-src"
                ];
                targets = [
                  "wasm32-unknown-unknown"
                  "x86_64-unknown-linux-gnu"
                ];
              })
            ];
          };
        };
    };
}
