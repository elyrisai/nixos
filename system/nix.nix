{ config, pkgs, ... }:

{
  nix = {
    enable = true;
    package = pkgs.nix;
    gc.automatic = true;
    distributedBuilds = true;
    optimise.automatic = true;
    extraOptions = "warn-dirty = false";
    settings = {
      allow-dirty = true;
      keep-outputs = true;
      keep-derivations = true;
      allow-dirty-locks = false;
      auto-optimise-store = true;
      accept-flake-config = false;
      flake-registry = "/etc/nix/registry.json";
      allowed-users = [
        "@wheel"
        "sai"
      ];
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };
  };
}
