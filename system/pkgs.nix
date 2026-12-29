{
  inputs,
  pkgs,
  lib,
  ...
}:

let
  dev_pkgs = with pkgs; [
    gcc
    gdb
    lua
    nasm
    nixfmt
    lldb
    cmake
    ninja
    gnumake
    clang
    clang-tools
    python3
    cmake-language-server
  ];

  core_util = with pkgs; [
    unzip
    unrar
    p7zip
    ncdu
    nix-du
    dnsutils
    usbutils
    cliphist # clipboard
    wl-clipboard # clip utils
    ddcutil # brightness
    ddcutil-service
    pavucontrol # volume
    vulkan-tools
    xdg-utils
    libnotify
    bibata-cursors
    mpv-handler # mpv external-url handler
    libmtp
    ffmpeg
    mediainfo
    socat
    imagemagick
    fontpreview
    ffmpegthumbnailer
    gpu-screen-recorder
    gnupg
    openssl
    networkmanager
    networkmanagerapplet
  ];

  list_pkgs = with pkgs; [
    fd
    jq
    bat
    git
    vim
    cava
    curl
    foot
    tree
    wget
    dmenu
    yazi
    neovim
    ripgrep
    cmatrix
    stylua
    vicinae
    tree-sitter
  ];

  common_pkgs = with pkgs; [
    # quickshell
    libnotify
    wl-clipboard
    cliphist
    brightnessctl
    playerctl
    bluez
    bluez-tools
  ];
in
{
  environment.systemPackages = lib.flatten [
    dev_pkgs
    core_util
    list_pkgs
    common_pkgs
  ];
}
