{ inputs, pkgs, ... }:

{
  imports = [ inputs.hermes-agent.homeManagerModules.default ];

  programs.hermes-agent = {
    enable = true;
    desktop.enable = true;
  };

  services.hermes-agent = {
    enable = true;
    gateway.enable = true;
    extraPackages = [ pkgs.curl pkgs.jq ];
    settings = {
      model = {
        base_url = "http://127.0.0.1:8080/v1";
        default = "qwen4-35b-a3b";
      };
    };
  };
}