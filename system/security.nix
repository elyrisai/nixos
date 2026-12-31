{ config, pkgs, ... }:

{
  security = {
    enableWrappers = true;
    # protectKernelImage = false;
    acme.acceptTerms = true;
    rtkit = {
      enable = true; # allows Pipewire to use realtime scheduler
      package = pkgs.rtkit;
    };
    sudo-rs = {
      enable = true;
      package = pkgs.sudo-rs;
      execWheelOnly = true;
      wheelNeedsPassword = false;
    };
  };
}
