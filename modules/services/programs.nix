{ pkgs, inputs, ... }:

{
    programs = {
        steam.enable = true;
        zsh.enable = true;
        nix-ld.enable = true;
        dconf.enable = true;
        niri.enable = true;
        coolercontrol.enable = true;
        luciole.enable = true;
    };
}