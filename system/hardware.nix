{ config, ... }:

{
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
      settings.General.FastConnectable = true;
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };
    i2c.enable = true;
  };
}
