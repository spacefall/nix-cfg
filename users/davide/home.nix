{ inputs, pkgs, ... }:

{
  imports = [
    #inputs.zen-browser.homeModules.beta # beta, twilight, or twilight-official
    inputs.helium-browser.homeModules.default
    ../../system/gnome-user.nix
  ];

  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    fastfetch
    nil
    nixd
  ];

  programs = {
    git = {
      enable = true;
      settings.user = {
        name = "spacefall";
        email = "91277246+spacefall@users.noreply.github.com";
      };
    };
    starship.enable = true;
    bash = {
      enable = true;
      enableCompletion = true;
    };
    helium-browser = {
      enable = true;
      setAsDefaultBrowser = true;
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
