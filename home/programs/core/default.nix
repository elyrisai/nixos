{ config, pkgs, ... }:

{
  imports = [
    ./cli
    ./editor
    # ./hyprland
    ./browser/zen.nix
    # ./browser/brave.nix
    # ./browser/zenTwilight.nix
    # ./browser/qutebrowser.nix
  ];
}
