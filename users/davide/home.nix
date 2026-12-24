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
  ];

  # basic configuration of git, please change to your own
  programs = {
    git = {
      enable = true;
      settings.user = {
        name = "spacefall";
        email = "91277246+spacefall@users.noreply.github.com";
      };
    };
    starship.enable = true;
    fish.enable = true;
    bash = {
      enable = true;
      enableCompletion = true;
      # interactiveShellInit = ''
      #   if ! [ "$TERM" = "dumb" ] && [ -z "$BASH_EXECUTION_STRING" ]; then
      #     exec nu
      #   fi
      # '';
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
