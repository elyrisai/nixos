{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    inputs.spicetify-nix.homeManagerModules.spicetify
  ];

  programs.spicetify = {
    enable = true;

    # Appearance
    theme = spicePkgs.themes.catppuccin;
    colorScheme = "mocha";

    # Extensions
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      hidePodcasts
      shuffle
      keyboardShortcut
      fullAppDisplay
      autoSkipExplicit
      bookmark
      popupLyrics
    ];

    # Custom apps
    enabledCustomApps = with spicePkgs.apps; [
      # marketplace
    ];

    # Linux / Wayland
    wayland = true;
  };
}
