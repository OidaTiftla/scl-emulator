{ pkgs ? import <nixpkgs> { } }:
with pkgs;
mkShell {
  buildInputs = [
    nixpkgs-fmt
    nodejs_22
    pnpm
  ];

  shellHook = ''
    echo "----------------------------------------"
    echo "Installing pnpm dependencies..."
    pnpm install
    echo "-----------------------------------------"
  '';
}
