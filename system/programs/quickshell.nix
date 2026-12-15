{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    quickshell

    kdePackages.qt5compat
    kdePackages.qtpositioning
    kdePackages.qtsvg
    kdePackages.qtmultimedia
    kdePackages.qtwayland

    python3
    python3Packages.pillow
  ];
}
