{ config, inputs, ... }:

{
  imports = [ inputs.degoog.nixosModules.default ];

  services.degoog = {
    enable = true;
    configurePostgres = true;

    environment = {
      DEGOOG_UNIX_SOCKET = "/var/run/degoog/degoog.sock";
    };
  };
}
