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

    umbriel.url = "github:noctalia-dev/umbriel";
    llama-cpp.url = "github:ggml-org/llama.cpp";
    nvf.url = "github:notashelf/nvf";
    luciole.url = "github:noctalia-dev/luciole";
    hermes-agent.url = "github:NousResearch/hermes-agent";
  };

  outputs = inputs@{ 
    self, 
    nixpkgs, 
    nixpkgs-stable, 
    home-manager, 
    nvf, 
    llama-cpp, 
    luciole, 
    noctalia,
    hermes-agent, 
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
        luciole.nixosModules.default
        noctalia.nixosModules.default
        hermes-agent.nixosModules.default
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
    devShells.x86_64-linux.riko = import ./modules/devShells/riko.nix { inherit nixpkgs; };

    nixosConfigurations = {
      nix-btw = mkHost ./hosts/desktop;
      rog-strix  = mkHost ./hosts/rog-strix;
      tpad490 = mkHost ./hosts/thinkpad;
    };
  };
}
