{
  config,
  pkgs,
  modulesPath,
  inputs,
  ...
}:
let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  programs.home-manager.enable = true;
  home = {
    username = "sai";
    homeDirectory = "/home/sai";
    stateVersion = "26.05";
    sessionVariables = {
      # QT_QPA_PLATFORM = "wayland";
    };

    packages = with pkgs; [
      deno
      dasel
      obsidian
      grim
      slurp
      satty
      pipes
      fastfetch
      nautilus
      papirus-icon-theme
      qt6Packages.qt6ct
      kdePackages.okular

    ];
  };

  imports = [
    ./xdg
    ./service
    ./programs/core
    ./programs/applications
  ];
}
