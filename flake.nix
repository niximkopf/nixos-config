{
  description = "Nixos-niri Konfiguration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    llama-cpp.url = "github:ggml-org/llama.cpp";
    hermes-agent.url = "github:NousResearch/hermes-agent";
    nvf.url = "github:notashelf/nvf";
    luciole.url = "github:noctalia-dev/luciole";
  };

  outputs = inputs@{ 
    self, 
    nixpkgs, 
    nixpkgs-stable, 
    home-manager, 
    nvf, 
    hermes-agent, 
    llama-cpp, 
    luciole, 
    noctalia,
    ... }:
  let
    pkgs-stable = import nixpkgs-stable {
      system = "x86_64-linux";
      config.allowUnfree = true;
    };
    mkHost = hostPath: nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs pkgs-stable; };
      modules = [
        hostPath
        home-manager.nixosModules.home-manager
        nvf.nixosModules.default
        hermes-agent.nixosModules.default
        luciole.nixosModules.default
        noctalia.nixosModules.default
        {
          home-manager = {
            useGlobalPkgs   = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs; };
            users.niximkopf.imports = [ (import ./home.nix) ];
          };
        }
      ];
    };
  in
  {
    nixosConfigurations = {
      nix-btw = mkHost ./hosts/desktop;
      rog-strix  = mkHost ./hosts/laptop;
      tpad490 = mkHost ./hosts/thinkpad;
    };
  };
}
