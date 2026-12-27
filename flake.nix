{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, mangowm, ...}@inputs: let
    inherit (nixpkgs) lib;
  in {
    nixosConfigurations.nixos = lib.nixosSystem {
      modules = [
        ./configuration.nix
        mangowm.nixosModules.mango
      ];
    };
  };
}