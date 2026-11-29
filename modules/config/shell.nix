{ config, pkgs, ... }:

{
  programs.zsh = {
    enable                    = true;
    autosuggestion.enable     = true;
    syntaxHighlighting.enable = true;
    enableCompletion          = true;
    dotDir                    = config.home.homeDirectory;

    shellAliases = {
      ls      = "eza --icons";
      la      = "eza -la --icons";
      cat     = "bat";
      cd      = "z";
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
      llama-start = "sudo systemctl start llama-cpp";
      llama-stop = "sudo systemctl stop llama-cpp";
      llama-restart = "sudo systemctl restart llama-cpp";
      llama-status = "sudo systemctl status llama-cpp";
    };

    initContent = ''
      eval "$(zoxide init zsh)"
    '';
  };
}
