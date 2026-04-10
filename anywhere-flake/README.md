# nixos-anywhere-flake

https://github.com/nix-community/nixos-anywhere-examples/

there is an argument for making hardware-config/disk-config a module instead of
putting it in each hosts folder as they are all going to be identical (bc vm
from same image)

i think this is cmd we should use?
```
nix run nixos-anywhere -- \
    --flake .#generic \
    --generate-hardware-config nixos-generate-config ./hosts/vpn/hardware-configuration.nix \
    nixos@###.###.###.###
```
