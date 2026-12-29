{ pkgs, ... }:

let
  devices = [
    "C9:26:02:27:F6:70" # Logitech MX Master 3
    "78:2B:64:10:6B:EE"  # Bose Revolve II SoundLink
  ];
in
{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
        JustWorksRepairing = "always";
      };
      Policy = {
        AutoEnable = true;
        ReconnectAttempts = 7;
        ReconnectIntervals = "1,2,4,8,16,32,64";
      };
    };
  };

  # Always unblock rfkill before starting BlueZ and recover from crashes
  systemd.services.bluetooth.serviceConfig = {
    ExecStartPre = "-${pkgs.util-linux}/bin/rfkill unblock bluetooth";
    Restart = "on-failure";
    RestartSec = 2;
  };

  # Auto-connect essential devices on every login (with retries & timeouts)
  systemd.user.services.bt-autoconnect = {
    description = "Auto-connect essential Bluetooth devices";
    after = [ "wireplumber.service" ];
    wantedBy = [ "default.target" ];
    path = [ pkgs.bluez pkgs.coreutils pkgs.gnugrep ];
    script = ''
      for _ in $(seq 1 15); do
        bluetoothctl show 2>/dev/null | grep -q "Powered: yes" && break
        sleep 1
      done

      for _ in $(seq 1 6); do
        all_connected=1
        for mac in ${builtins.concatStringsSep " " devices}; do
          if ! bluetoothctl info "$mac" 2>/dev/null | grep -q "Connected: yes"; then
            all_connected=0
            timeout 10 bluetoothctl connect "$mac" >/dev/null 2>&1 || true
          fi
        done
        [ "$all_connected" -eq 1 ] && exit 0
        sleep 3
      done
    '';
    serviceConfig.Type = "oneshot";
  };

  services.blueman.enable = true;
  services.power-profiles-daemon.enable = true;
  services.printing.enable = true;
}
