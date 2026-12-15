{
  config,
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    ./foot.nix
    ./wofi.nix
    ./imv_mpv.nix
    ./zathura.nix
    # ./network/vesktop.nix
    inputs.luciole.homeModules.default
  ];

  programs.luciole = {
    enable = true;
    # settings = {
    #   browser = {
    #     view_mode = "grid";
    #     show_hidden = false;
    #   };
    # };
  };
}
