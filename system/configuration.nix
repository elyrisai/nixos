{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./programs
    ./pkgs.nix
    ./boot.nix
    ./networking.nix
    ./services.nix
  ];

  users.users.sai = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      tree
    ];
  };

  time.timeZone = "Asia/Dhaka";
  nixpkgs.config.allowUnfree = true;

  system = {
    # nixos.codeName = "Zokor";
    stateVersion = "26.05";
  };

  systemd = {
    network.wait-online.enable = false;
  };

  nix = {
    enable = true;
    package = pkgs.nix;
    extraOptions = "warn-dirty = false";
    gc.automatic = true;
    optimise.automatic = true;
    settings = {
      allow-dirty = true;
      allow-dirty-locks = false;
      allowed-users = [
        "@wheel"
        "sai"
      ];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };

  hardware = {
    enableAllFirmware = true;
    amdgpu = {
      initrd.enable = true;
      overdrive.enable = true;
      overdrive.ppfeaturemask = "0xffffffff";
    };

    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };
    i2c.enable = true;
  };

}
