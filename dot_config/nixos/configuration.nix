{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/nvidia.nix
    ./modules/hardware.nix
    ./modules/desktop.nix
    ./modules/dev.nix
    ./modules/packages.nix
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 5;

  networking.hostName = "marsnix";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Mexico_City";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.mars = {
    isNormalUser = true;
    description = "mars";
    extraGroups = [ "docker" "wheel" "networkmanager" "video" ];
    shell = pkgs.bash;
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  system.stateVersion = "25.11";
}
