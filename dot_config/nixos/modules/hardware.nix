{ ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings.General.FastConnectable = true;
  };

  powerManagement.resumeCommands = ''
    systemctl restart bluetooth
  '';

  services.blueman.enable = true;
  services.power-profiles-daemon.enable = true;
  services.printing.enable = true;
}
