# adapted from: https://github.com/AnarchoBooleanism/nixos-cloud-init-installer
# (i just removed the things i dont use)

{ pkgs, lib, modulesPath, ... }: {
    imports = [
        (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    # Boot faster
    boot.loader.timeout = lib.mkForce 1;

    # Enable serial console, for direct access
    boot.kernelParams = [
        "console=ttyS0,115200"
        "console=tty1"
    ];

    # Enabling things for easy connectivity and for integration with Proxmox, as well as other hypervisors
    services.cloud-init.enable = true;
    services.cloud-init.network.enable = true;
    services.openssh = {
        enable = true;
        settings.PermitRootLogin = "prohibit-password";
    };
    services.qemuGuest.enable = true;
    services.spice-vdagentd.enable = true;

    security.sudo.wheelNeedsPassword = false;
    environment.systemPackages = with pkgs; [ cloud-init ];
}
