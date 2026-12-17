{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    config = {
      user = {
        Name = "niximkopf"; # Replace with your actual name
        Email = "niximkopf@proton.me"; # Replace with your actual email
      };
      credential.helper = "store";
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };
}