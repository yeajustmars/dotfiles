{ pkgs, ... }:

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.desktopManager.plasma6.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = false;
  };

  programs.firefox.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.pipewire.wireplumber.extraConfig."10-bluez" = {
    "monitor.bluez.properties" = {
      "bluez5.enable-sbc-xq" = true;
      "bluez5.enable-msbc" = true;
      "bluez5.enable-hw-volume" = true;
    };
    "monitor.bluez.rules" = [
      {
        matches = [
          { "device.name" = "~bluez_card.*"; }
        ];
        actions = {
          update-props = {
            "bluez5.auto-connect" = [ "a2dp_sink" "hfp_hf" ];
            "bluez5.hw-volume" = [ "a2dp_sink" "hfp_hf" ];
          };
        };
      }
    ];
  };
  services.pipewire.wireplumber.extraConfig."11-disable-bose-usb" = {
    "monitor.alsa.rules" = [
      {
        matches = [
          { "device.description" = "~Bose Revolve.*"; }
        ];
        actions = {
          update-props = {
            "device.disabled" = true;
          };
        };
      }
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
  ];

  programs.dconf.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.hyprland = {
      default = [ "hyprland" "gtk" ];
      "org.freedesktop.impl.portal.Settings" = [ "gtk" ];
    };
  };

  environment.systemPackages = with pkgs.kdePackages; [
    breeze
    breeze-icons
    kconfig
    plasma-integration
  ];

  environment.pathsToLink = [ "/share/color-schemes" ];

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "kde";
  };
}
