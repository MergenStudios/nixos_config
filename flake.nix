{
  description = "NixOS with Flakes, Home Manager, and Plasma Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = { nixpkgs, home-manager, plasma-manager, ... }:
    let
      # Single source of truth: change these here and nowhere else.
      username = "mergen";
      fullName = "Mergen Studios";
      hostname = "nixos";
    in {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        # Makes these values available as arguments in every NixOS module
        specialArgs = { inherit username fullName hostname; };

        modules = [
          ./configuration.nix

          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "hm-bak";

              sharedModules = [
                plasma-manager.homeModules.plasma-manager
              ];

              users.${username} = import ./home.nix;
            };
          }
        ];
      };
    };
}
