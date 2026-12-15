### NixOS config

This configuration is intended for my personal use. Feel free to take inspiration or use it as a reference, but don't copy anything marked with a ❌ in the commits.

------
### structure

```text
.
├── flake.nix                           # Flake entrypoint and inputs
├── system/                             # NixOS system-level configuration
│   ├── configuration.nix               # core system configuration
│   ├── hardware-configuration.nix
│   ├── boot.nix
│   ├── networking.nix  
│   ├── services.nix                    # system-level services
│   ├── pkgs.nix
│   └── programs/                       # System-wide program configurations
│
├── home/                               # Home Manager user configuration
│   ├── default.nix
│   ├── programs/                       # User-level program configurations
│   └── ...
├── extraconfig/                        # External application configs (not related)
```

### credits

- [nixwebring](nixweb.ring) - tons of configuration examples from nix nerds
- [fufexan](fufexan.net) and [raf](notashelf.dev) - stole lot of configs at the begining
- [nix forum](https://discourse.nixos.org/) - for debugging errors 
- [mynixos](https://mynixos.com/) - cool documentaion


