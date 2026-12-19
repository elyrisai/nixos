{ inputs, pkgs, ... }:

let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  environment.pathsToLink = [ "/share/icons" ];

  environment.systemPackages = with pkgs; [
    hyprshutdown
    # hyprqt6engine
    hyprsysteminfo
  ];

  programs = {
    xwayland.enable = true;

    hyprland = {
      enable = true;
      withUWSM = true;
      # plugins = [
      #   inputs.gloview.packages.${pkgs.stdenv.hostPlatform.system}.gloview
      #   inputs.hyprliquid.packages.${pkgs.stdenv.hostPlatform.system}.default
      # ];
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      portalPackage =
        inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;

    };
  };
}
