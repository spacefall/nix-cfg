{ pkgs, ... }:
{
  # Enable the GNOME Desktop Environment.
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    gnome = {
      core-developer-tools.enable = false;
      games.enable = false;
    };
  };

  # Adwaita theme for Qt
  environment = {
    systemPackages = with pkgs; [
      # Themes the app titlebars
      qadwaitadecorations
      qadwaitadecorations-qt6
      # Themes the apps
      qgnomeplatform
      qgnomeplatform-qt6

      blackbox-terminal
    ];

    # GNOME "core-apps", some are disabled because of replacements or unusd
    gnome.excludePackages = with pkgs; [
      # baobab
      # decibels
      epiphany
      # gnome-calculator
      # gnome-calendar
      # gnome-characters
      # gnome-clocks
      # gnome-connections
      gnome-console
      # gnome-contacts
      # gnome-font-viewer
      # gnome-logs
      # gnome-maps
      gnome-music
      # gnome-system-monitor
      # gnome-text-editor
      # gnome-weather
      # loupe
      # nautilus
      # papers
      # showtime
      simple-scan
      snapshot
      yelp
      gnome-tour
      gnome-user-docs
    ];
  };
}
