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

    ../../modules/services/sddm.nix
    ../../modules/services/audio.nix
    ../../modules/services/programs.nix
    ../../modules/services/tailscale.nix
    
    ../../modules/config/nvim.nix
  ];

  networking = {
    hostName = "tpad490";
    networkmanager.enable = true;
    firewall = {
      enable          = true;
      allowedTCPPorts = [ 53317 ];
      allowedUDPPorts = [ 53317 ];
    };
  };

  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 16*1024;
  }];

  services = {
    xserver = {
    	videoDrivers = [ "intel" ];
    };
  };
}
