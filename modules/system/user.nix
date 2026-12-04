{ pkgs, ... }:

{
  users.users.niximkopf = {
    isNormalUser = true;
    shell        = pkgs.zsh;
    extraGroups  = [
      "wheel"
      "networkmanager"
      "plugdev"
      "libvirtd"
      "video"
      "audio"
      "docker"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJq+gY8Fnfsouebm2+x1RTgz8cSTQM4kBx88fKl/LXEN niximkopf@tpad490"
    ];
  };
}
