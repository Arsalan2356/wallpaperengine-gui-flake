{
  description = "Nix Flake for wallpaperengine-gui";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in

  {
    packages.x86_64-linux.wallpaperengine-gui = import ./wpgui.nix {inherit pkgs;};

    packages.x86_64-linux.default = self.packages.x86_64-linux.wallpaperengine-gui;

  };
}
