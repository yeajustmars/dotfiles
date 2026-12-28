{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  networking.hosts = {
    "192.168.200.200" = [
      "local.shorttrack.dev"
      "services.local.shorttrack.dev"
      "x.local.shorttrack.dev"
    ];
  };

  environment.variables = {
    PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig:${pkgs.wayland.dev}/lib/pkgconfig";
    OPENSSL_DIR = "${pkgs.openssl.dev}";
    OPENSSL_LIB_DIR = "${pkgs.openssl.out}/lib";
    OPENSSL_INCLUDE_DIR = "${pkgs.openssl.dev}/include";
  };
}
