{ modulesPath, lib, pkgs, ... } @ args:

{
    imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
        (modulesPath + "/profiles/qemu-guest.nix")
        ./disk-config.nix
    ];

    boot.loader.grub = {
        # no need to set devices, disko will add all devices that have a EF02 partition to the list already
        # devices = [ ];
        efiSupport = true;
        efiInstallAsRemovable = true;
    };
    services.openssh.enable = true;

    environment.systemPackages = with pkgs; map lib.lowPrio [
        vim
        curl
        gitMinimal
    ];

    users.users.root.openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINjzfMoC4FP7zg5sVO9WbeduubA48fYNJK6cgjESWrr8 eimi"
    ];

    system.stateVersion = "25.11";
}
