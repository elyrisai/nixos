{ pkgs, ... }:
{
  wayland.windowManager.hyprland.plugins = [
    (pkgs.callPackage ./plugin.nix { })
  ];
}
