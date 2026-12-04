{ config, pkgs, ... }:

{
  programs.zsh = {
    enable                    = true;
    autosuggestion.enable     = true;
    syntaxHighlighting.enable = true;
    enableCompletion          = true;
    dotDir                    = config.home.homeDirectory;

    shellAliases = {
      ls      = "eza --icons -l";
      la      = "eza -la --icons -l";
      cat     = "bat";
      cd      = "z";
      ssh     = "kitten ssh";
      
      rebuild = "sudo nixos-rebuild switch --flake ~/.nixos";
      update  = "nix flake update";
      cleanup = "sudo nix-collect-garbage -d";

      gs      = "git status";
      gp      = "git push";
      gl      = "git pull";
      ga      = "git add .";
      gc      = "git commit -m";

      ff      = "fastfetch";
      momoi   = "momoisay -f";
      matrix  = "cmatrix -C blue";
      lava    = "lavat -c blue";

      start   = "sudo systemctl start";
      stop    = "sudo systemctl stop";
      restart = "sudo systemctl restart";
      status  = "sudo systemctl status";
    };

    initContent = ''
      eval "$(zoxide init zsh)"
    '';
  };
}
