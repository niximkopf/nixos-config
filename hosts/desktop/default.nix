{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix

    ../../modules/system/services.nix
    ../../modules/system/boot.nix
    ../../modules/system/nix.nix
    ../../modules/system/packages.nix
    ../../modules/system/timezone.nix
    ../../modules/system/user.nix
    ../../modules/system/fonts.nix

    ../../modules/services/asus.nix
    ../../modules/services/sddm.nix
    ../../modules/services/audio.nix
    ../../modules/services/programs.nix
    ../../modules/services/llama.nix
    ../../modules/services/docker.nix
    ../../modules/services/vm.nix
    
    ../../modules/config/nvim.nix
    ../../modules/config/anki.nix
    ../../modules/config/hermes
  ];

  networking = {
    hostName = "nix-btw";
    networkmanager.enable = true;
    firewall = {
      enable          = true;
      allowedTCPPorts = [ 53317 8080 ];
      allowedUDPPorts = [ 53317 ];
    };
  };

  services = {
    xserver = {
    	videoDrivers = [ "amdgpu" ];
    };
  };
}
