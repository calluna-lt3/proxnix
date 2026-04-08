{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
        disko = {
            url                    = "github:nix-community/disko";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { nixpkgs, disko, ... }:
    {
        # nix run nixos-anywhere --flake .#generic --generate-hardware-config nixos-generate-config ./hardware-configuration.nix nixos@<ip>
        nixosConfigurations.generic = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = [
                disko.nixosModules.disko
                ./configuration.nix
                ./hardware-configuration.nix
            ];
        };
    };
}
