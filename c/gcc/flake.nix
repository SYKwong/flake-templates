{
  description = "C (GCC) playground with Ceedling (Unity + CMock), gcc, gdb, just, and clangd";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f (import nixpkgs { inherit system; }));
    in
    {
      devShells = forAllSystems (
        pkgs:
        let
          rubyEnv = pkgs.bundlerEnv {
            name = "ceedling-ruby-env";
            inherit (pkgs) ruby;
            gemdir = ./.;
          };
          mkGccShell = pkgs.mkShell.override { stdenv = pkgs.gcc16Stdenv; };
        in
        {
          default = mkGccShell {
            packages = [
              rubyEnv
              rubyEnv.wrappedRuby
              pkgs.clang-tools
              pkgs.gdb
              pkgs.just
            ];
          };
        }
      );
    };
}
