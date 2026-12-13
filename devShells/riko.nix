{ nixpkgs }:
let
  pkgs = nixpkgs.legacyPackages.x86_64-linux;
in
pkgs.mkShell {
  packages = with pkgs; [
    uv
    python312
    portaudio
    ffmpeg
    pkg-config
  ];

  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
    pkgs.portaudio
    pkgs.libsndfile
    pkgs.ffmpeg
    pkgs.stdenv.cc.cc.lib
    pkgs.zlib
  ];

  UV_PYTHON = "${pkgs.python312}/bin/python";
  UV_PYTHON_DOWNLOADS = "never";

  shellHook = ''
    echo "riko devshell | uv $(uv --version) | python $(python --version 2>&1)"
    echo "Run:  cd ~/Projects/riko_project && uv sync && uv run main.py"
  '';
}