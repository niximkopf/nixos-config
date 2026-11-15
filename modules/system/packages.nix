{ pkgs, pkgs-stable, ... }:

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

    # ── Design ───────────────────────────────────────────────
    sddm-astronaut
    bibata-cursors
    fastfetch
    cava
    lavat
    cmatrix
    noctalia
    openrgb
    vial
    (pkgs.callPackage ../../pkgs/momoisay { })
    kitty-themes

    # ── Programming ───────────────────────────────────────────
    python3
    gcc
    gnumake
    quickshell

    # ── Apps ──────────────────────────────────────────────────
    firefox
    #Defekt(discord.override { withVencord = true; })
    vesktop
    nemo-with-extensions
    win2xcur
    localsend
    (prismlauncher.override{jdks = [jdk25 jdk21 jdk17 jdk8];})
    easyeffects
    qbittorrent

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