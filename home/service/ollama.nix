{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.ollama = {
    enable = true;

    package = pkgs.ollama;
    acceleration = false;

    # Local API only.
    host = "127.0.0.1";
    port = 11434;
  };
}
