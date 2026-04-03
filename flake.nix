{
  description = "mikuri flake - finix (finit as PID 1)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    noctalia-shell = {
      url = "github:Noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.noctalia-qs.follows = "noctalia-qs";
    };

    noctalia-qs = {
      url = "github:noctalia-dev/noctalia-qs";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    finix.url = "github:finix-community/finix";
  };

  outputs = { self, nixpkgs, finix, ... }@inputs:
  let
    pkgs = import nixpkgs {
      system = "x86_64-linux";
      config.allowUnfree = true;
    };
  in
  {
    nixosConfigurations.nixos = finix.lib.finixSystem {
      lib = nixpkgs.lib;
      specialArgs = { inherit inputs; };
      modules =
        builtins.attrValues finix.nixosModules
        ++ [
          { nixpkgs.pkgs = pkgs; }

          ./hardware.nix
          ./configuration.nix
          ./greeter.nix
          ./kernel.nix
          ./servicio.nix
          ./portal.nix
          ./pkgs.nix
          ./gamemode.nix
        ];
    };
  };
}
