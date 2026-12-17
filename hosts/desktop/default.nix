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
    ../../modules/services/docker.nix
    ../../modules/services/vm.nix
    ../../modules/services/tailscale.nix
    ../../modules/services/ssh.nix

    ../../modules/services/ai/llama.nix
    ../../modules/services/ai/strata.nix
    ../../modules/services/ai/speech.nix
    ../../pkgs/speechcpp
    
    ../../modules/config/git.nix
    ../../modules/config/nvim.nix
    ../../modules/config/anki.nix

    ../../modules/config/agents/qwen-code.nix
  ];

  networking = {
    hostName = "nix-btw";
    networkmanager.enable = true;
    firewall = {
      enable          = true;
      trustedInterfaces = [ "tailscale0" ];
      allowedTCPPorts = [ 53317 8080 ];
      allowedUDPPorts = [ 53317 ];
    };
  };
  
  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 32*1024;
  }];
  zramSwap.enable = true;

  services = {
    xserver = {
    	videoDrivers = [ "amdgpu" ];
    };
  };
}
