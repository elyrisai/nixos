{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./programs
    ./nix.nix
    ./pkgs.nix
    ./boot.nix
    ./hardware.nix
    ./services.nix
    ./security.nix
    ./networking.nix
    ./hardware-configuration.nix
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

}
