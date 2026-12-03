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

      llama-start   = "sudo systemctl start llama-cpp";
      llama-stop    = "sudo systemctl stop llama-cpp";
      llama-restart = "sudo systemctl restart llama-cpp";
      llama-status  = "sudo systemctl status llama-cpp";

      strata-start   = "sudo systemctl start strata";
      strata-stop    = "sudo systemctl stop strata";
      strata-restart = "sudo systemctl restart strata";
      strata-status  = "sudo systemctl status strata";

      speech-start   = "sudo systemctl start speech";
      speech-stop    = "sudo systemctl stop speech";
      speech-restart = "sudo systemctl restart speech";
      speech-status  = "sudo systemctl status speech";
    };

    initContent = ''
      eval "$(zoxide init zsh)"
    '';
  };
}
