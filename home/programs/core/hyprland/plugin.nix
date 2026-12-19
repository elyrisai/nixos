{
  lib,
  fetchFromGitHub,
  cmake,
  pkg-config,
  luajit,
  stb,
  systemd,
  hyprland,
  hyprlandPlugins,
}:

let
  gloview = hyprlandPlugins.mkHyprlandPlugin (finalAttrs: {
    pluginName = "gloview";
    version = "0.3.0";

    src = fetchFromGitHub {
      owner = "fedsfarm";
      repo = "gloview";
      rev = "main";
      hash = lib.fakeHash;
    };

    nativeBuildInputs = [
      cmake
      pkg-config
    ];

    buildInputs = [
      luajit
    ];

    meta = {
      homepage = "https://github.com/fedsfarm/gloview";
      description = "Mission Control-style overview plugin for Hyprland";
      license = lib.licenses.gpl3Plus;
      platforms = lib.platforms.linux;
    };
  });

  hyprliquid = hyprlandPlugins.mkHyprlandPlugin (finalAttrs: {
    pluginName = "hyprliquid";
    version = "0.3.0";

    src = fetchFromGitHub {
      owner = "zaregototsukai";
      repo = "hyprliquid";
      rev = "main";
      hash = lib.fakeHash;
    };

    nativeBuildInputs = [
      cmake
      pkg-config
    ];

    buildInputs = [
      stb
      systemd
    ];

    cmakeFlags = [
      "-DCMAKE_BUILD_TYPE=Release"
    ];

    meta = {
      homepage = "https://github.com/zaregototsukai/hyprliquid";
      description = "Liquid Glass and transparency effects for Hyprland";
      license = lib.licenses.bsd3;
      platforms = lib.platforms.linux;
    };
  });

in
[
  gloview
  hyprliquid
]
