{
  description = "OpenSCAD (Manifold) parametric 3D CAD template with openscad-unstable, orca-slicer, print-profile.json, just, and headless preview rendering";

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
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            pkgs.jq
            pkgs.just
            pkgs.openscad-unstable
          ]
          ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
            pkgs.mesa
            pkgs.orca-slicer
          ];

          OPENSCAD_MESA_PREFIX = pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isLinux "${pkgs.mesa}";
          ORCA_BBL_PROFILES = pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isLinux "${pkgs.orca-slicer}/share/OrcaSlicer/profiles/BBL";
        };
      });
    };
}
