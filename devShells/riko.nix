{
  devShells.x86_64-linux.riko = let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in pkgs.mkShell {
    packages = [ pkgs.uv pkgs.python312 pkgs.portaudio pkgs.ffmpeg ];
    
    LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
      pkgs.portaudio pkgs.libsndfile pkgs.stdenv.cc.cc.lib pkgs.zlib
    ];

    UV_PYTHON = "${pkgs.python312}/bin/python";
    UV_PYTHON_DOWNLOADS = "never";
  };
}