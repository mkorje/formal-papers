{
  description = "Development shell for formalizing and contributing papers";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
    in
    {
      devShells = nixpkgs.lib.genAttrs systems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              git
              gh
              curl
              python3
              ripgrep
              elan # Supplies lean and lake using the current package's lean-toolchain.
              zstd
            ];
          };
        });
    };
}
