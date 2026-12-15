{ config, pkgs, ... }:

{
  hydenix.hm.hyprland.extraConfig = ''
    input {
      kb_layout = us
      kb_variant = altgr-intl
    }
  '';
}
