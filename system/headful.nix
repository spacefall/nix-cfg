{ pkgs, ... }:

{
  imports = [ ./common.nix ];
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

    # Enable the COSMIC Desktop Environment.
    displayManager.cosmic-greeter.enable = true;
    desktopManager.cosmic.enable = true;
    system76-scheduler.enable = true;
    oo7.enable = true;
    gvfs.enable = true;
  };
}
