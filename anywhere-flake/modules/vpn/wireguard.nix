{ config, pkgs, lib, ... }:

{
    options.proxnix.wireguard = lib.mkEnableOption "wireguard server";
}
