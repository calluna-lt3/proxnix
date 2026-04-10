{ config, lib, pkgs, ... }:

{
    options.proxnix.networking = {
        enable = lib.mkEnableOption "proxnix networking";
        hostname = lib.mkOption {
            description = "system hostname";
            type = lib.types.uniq lib.types.str;
        };
    };

    config = lib.mkIf config.proxnix.networking.enable {
        networking = {
            hostName = config.proxnix.networking.hostname;
            useDHCP = false;
            defaultGateway = {
                address = "192.168.1.1";
                interface = "ens18"; # unsure if this is *always the interface
            };
        };

    };
}
