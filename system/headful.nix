{ pkgs, ... }:

{
  # Related to sound
  security.rtkit.enable = true;

  # Adwaita theme for Qt
  environment.systemPackages = with pkgs; [
    # Themes the app titlebars
    qadwaitadecorations
    qadwaitadecorations-qt6
    # Themes the apps
    qgnomeplatform
    qgnomeplatform-qt6
  ];

  services = {
    # Enable CUPS to print documents.
    printing.enable = true;
    # Enable sound with pipewire.
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # If you want to use JACK applications, uncomment this
      # jack.enable = true;
    };
    # Enable the GNOME Desktop Environment.
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    gnome = {
      core-developer-tools.enable = false;
      games.enable = false;
    };
  };

  # GNOME "core-apps", some are disabled because of replacements or unusd
  environment.gnome.excludePackages = with pkgs; [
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
}
