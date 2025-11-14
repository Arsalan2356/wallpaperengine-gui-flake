{
  pkgs,
}:

pkgs.stdenv.mkDerivation rec {
  pname = "wallpaperengine-gui";
  version = "1.1.6";

  src = pkgs.fetchFromGitHub {
    owner = "MikiDevLog";
    repo = "wallpaperengine-gui";
    rev = "v${version}";
    hash = "sha256-A2+8zKHns1UKQ5r0XXp0AaNAB+eAnEe8GfKpiARrqVY=";
  };

  nativeBuildInputs = [
    pkgs.cmake
    pkgs.gcc
    pkgs.qt6.wrapQtAppsHook
  ];

  buildInputs = [
    pkgs.qt6.qtbase
    pkgs.qt6.qtwebengine
    pkgs.qt6.qtmultimedia
  ];

  buildPhase = ''
    cmake ..
    make -j$(nproc)
  '';
}
