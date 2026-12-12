{
  description = "Brand Typst package development environment";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
        eachSystem = f: nixpkgs.lib.genAttrs systems (system: f (import nixpkgs { inherit system; }));
    in {
      devShells = eachSystem (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [ python311 just typst typstyle ];
          shellHook = ''
            echo "Brand: create .venv and install requirements-dev.txt for the pinned 0.15.0 checks."
            echo "Nixpkgs Typst may differ; the Python runner enforces the release compiler."
          '';
        };
      });
    };
}
