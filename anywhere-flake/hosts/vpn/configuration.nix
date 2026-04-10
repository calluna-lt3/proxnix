{ modulesPath, lib, pkgs, ... }:

{
    imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
        (modulesPath + "/profiles/qemu-guest.nix")
        ./disk-config.nix
        ./modules
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    boot.loader.grub = {
        efiSupport = true;
        efiInstallAsRemovable = true;
    };

    services.openssh.enable = true;
    services.qemuGuest.enable = true;

    users.users.root.openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINjzfMoC4FP7zg5sVO9WbeduubA48fYNJK6cgjESWrr8 eimi"
    ];

    users.users.root.password = "what";

    environment.systemPackages = with pkgs; map lib.lowPrio [
        vim
        curl
        gitMinimal
    ];

    system.stateVersion = "25.11";
}
