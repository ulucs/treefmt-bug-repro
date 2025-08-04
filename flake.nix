{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, self }: {
    formatter = nixpkgs.lib.genAttrs ["x86_64-linux" "aarch64-darwin"] (system: let
      pkgs = import nixpkgs { inherit system; };
      inherit (pkgs) lib;
      treefmt' = pkgs.treefmt.withConfig {
        settings.formatter.mdformat = {
          command = lib.getExe pkgs.mdformat;
          excludes = [ ];
          includes = [ "*.md" ];
          options = [ ];
        };
        settings.formatter.prettier = {
          command = lib.getExe pkgs.prettier;
          excludes = [ ];
          includes = [
            "*.md"
          ];
          options = [ "--write" ];
        };
      };
    in treefmt');
  };
}