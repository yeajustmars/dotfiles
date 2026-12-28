{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Desktop / Wayland utilities
    grim
    hypridle
    hyprlock
    kanshi
    kdePackages.dolphin
    pciutils
    slurp
    waybar
    wl-clipboard

    # Terminals & shell
    alacritty
    btop
    chezmoi
    ghostty
    kitty
    neovim
    ripgrep
    starship
    tmux
    tree
    unzip

    # Dev & cloud
    babashka
    clang
    clj-kondo
    clojure
    dig
    ffmpeg
    gcc
    gh
    git
    git-lfs
    gnupg
    go
    (google-cloud-sdk.withExtraComponents [
      google-cloud-sdk.components.gke-gcloud-auth-plugin
    ])
    jdk21
    jupyter
    k9s
    kubectl
    kubecolor
    kubernetes-helm
    leiningen
    libiconv
    litecli
    luajit
    maven
    minikube
    nixd
    nodejs_24
    openssh
    openssl
    pkg-config
    postman
    redis
    rustup
    sqlite

    # Apps
    chromium
    gimp-with-plugins
    google-chrome
    signal-desktop
    slack
    spicetify-cli
    spotify
    vlc
  ];
}
