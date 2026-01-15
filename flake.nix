{
  description = "Native, blazing-fast screenshot tool for wlroots based compositors such as sway and river";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { nixpkgs, ... }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    packages.${system}.default = pkgs.rustPlatform.buildRustPackage rec {
      pname = "wayshot";
      version = "1.4.2";

      src = pkgs.fetchFromGitHub {
        owner = "waycrate";
        repo = "wayshot";
        rev = "v1.4.2";
        sha256 = "sha256-AbgUaG5r1GYQb8hV0TRId96VxF+K/WBwxKtVmtvPcQ8=";
      };

      nativeBuildInputs = with pkgs; [
        gnumake
        pkg-config
      ];
      buildInputs = with pkgs; [
        wayland
        glib
        pango
        libGL
        libjxl
        libgbm
      ];

      cargoHash = "sha256-t8uFK/nGsgZEaz/gnLFB0X2WHCHmFRQliP5Yr+M5UyE=";

      doCheck = false;
    };
  };
}
