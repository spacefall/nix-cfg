{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ home-manager, nixpkgs, ... }:
    {
      nixosConfigurations.tophat = nixpkgs.lib.nixosSystem {
        modules = [
          ./hosts/tophat
          ./system
          ./system/wifi.nix
          ./system/headful.nix
          ./users/davide

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.davide = import ./users/davide/home.nix;
          }
        ];
      };
    };
}
