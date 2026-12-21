{ pkgs, inputs, ... }:
{
  imports = [ inputs.hyprliquid.homeManagerModules.default ];

  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    systemd.enable = false;
    hyprliquid.enable = true;
    # plugins = [ inputs.gloview.packages.${pkgs.system}.gloview ];
  };
}
