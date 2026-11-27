{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    # ── Tools ──────────────────────────────────────────
    nodejs
    wget
    curl
    unzip
    psmisc
    lshw
    nix-tree
    nvd
    xwayland-satellite
    amdgpu_top
    eza
    bat
    ripgrep
    fd
    zoxide
    fzf
    gitui
    btop
    ncdu
    file
    lm_sensors
    smartmontools

    # ── Design ───────────────────────────────────────────────
    sddm-astronaut
    bibata-cursors
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    fastfetch
    cava
    lavat
    cmatrix
    openrgb
    vial
    (pkgs.callPackage ../../pkgs/momoisay { })
    kitty-themes
    mpvpaper

    # ── Programming ───────────────────────────────────────────
    python3
    gcc
    gnumake
    cmake
    quickshell

    # ── Apps ──────────────────────────────────────────────────
    firefox
    vesktop
    win2xcur
    localsend
    (prismlauncher.override{jdks = [jdk25 jdk21 jdk17 jdk8];})
    easyeffects
    qbittorrent

    # ── Ai Tools ──────────────────────────────────────────────
    (pkgs.callPackage ./strata.nix {})
    portaudio

    # ── Editor ────────────────────────────────────────────────
    saber
    gnome-text-editor
    neovim
    libreoffice
    blender
    obs-studio
    vscode

    # ── Media ─────────────────────────────────────────────────
    loupe
    mpv
    yt-dlp
    rmpc
    mpc
  ];
}