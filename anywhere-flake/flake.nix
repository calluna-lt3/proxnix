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
        # ./hosts should be *similar with only module changes, can make this a
        # function?
        nixosConfigurations = {
            # generic = nixpkgs.lib.nixosSystem {
            #     system = "x86_64-linux";
            #     modules = [
            #         disko.nixosModules.disko
            #         ./configuration.nix
            #         ./hardware-configuration.nix
            #     ];
            # };

            vpn = nixpkgs.lib.nixosSystem {
                system = "x86_64-linux";
                modules = [
                    disko.nixosModules.disko
                    import ./hosts/vpn
                ];
            };
        };
    };
}
