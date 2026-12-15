{
  inputs,
  config,
  pkgs,
  ...
}:

{
  services = {
    # blueman.enable = true;
    dbus = {
      enable = true;
      implementation = "broker";
    };

    gvfs.enable = true;
    lact.enable = true;
    mysql = {
      enable = true;
      package = pkgs.mysql84;
      # package = pkgs.mariadb;
    };
    openssh = {
      enable = true;
      startWhenNeeded = true;
      settings = {
        PasswordAuthentication = true;
        PermitRootLogin = "no"; # Never allow direct root login
      };
    };

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
    };

    # keyd = {
    #   enable = true;
    #   keyboards = {
    #     default = {
    #       ids = [ "*" ];
    #       settings = {
    #         main = {
    #           capslock = "esc";
    #
    #           # OR, "Tap=Esc, Hold=Ctrl" behavior:
    #           # capslock = "overload(control, esc)";
    #         };
    #       };
    #     };
    #   };
    # };
    #
    # hyprpolkitagent = {
    #   enable = true;
    #   packages = pkgs.hyprpolkitagent;
    # };

    xserver = {
      videoDrivers = [ "amdgpu" ];
    };

  };
}
