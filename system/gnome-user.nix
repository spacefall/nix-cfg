{ lib, pkgs, ... }:
let
  extensions = with pkgs.gnomeExtensions; [
    blur-my-shell
    just-perfection
    caffeine
  ];
in
{
  home.packages = extensions;

  dconf = {
    enable = true;
    settings = {
      # Dark theme
      "org/gnome/desktop/interface".color-scheme = "prefer-dark";
      "org/gnome/shell" = {
        always-show-log-out = true;
        # Enable extensions
        enabled-extensions = lib.forEach extensions (x: x.extensionUuid);
      };
      "com/raggesilver/BlackBox" = {
        custom-shell-command = "fish";
        easy-copy-paste = true;
        fill-tabs = true;
        remember-window-size = true;
        use-custom-command = true;
        working-directory-mode = 1;
      };
    };
  };

}
