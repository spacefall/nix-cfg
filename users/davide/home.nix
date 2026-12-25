{ pkgs, ... }:

{
  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    fastfetch
    # lz4
    # zip
    # xz
    # unzip
    # iotop # io monitoring
    # iftop # network monitoring
    # sysstat
    lm_sensors # for `sensors` command
    # ethtool
    pciutils # lspci
    usbutils # lsusb
    nil
    nixd
    gnomeExtensions.blur-my-shell
    gnomeExtensions.just-perfection
  ];

  dconf = {
    enable = true;
    settings = {
      # Dark theme
      "org/gnome/desktop/interface".color-scheme = "prefer-dark";
      "org/gnome/shell" = {
        always-show-log-out = true;
        # Enable extensions
        enabled-extensions = with pkgs.gnomeExtensions; [
          blur-my-shell.extensionUuid
          just-perfection.extensionUuid
        ];
      };
    };
  };

  programs = {
    git = {
      enable = true;
      settings.user = {
        name = "spacefall";
        email = "91277246+spacefall@users.noreply.github.com";
      };
    };
    starship.enable = true;
    ghostty = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      settings = {
        command = "direct:fish";
      };
    };
    bash = {
      enable = true;
      enableCompletion = true;
    };
  };

  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.11";
}
