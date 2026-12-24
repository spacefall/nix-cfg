{ pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."davide" = {
    isNormalUser = true;
    description = "davide";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGSJtKgFW7jTm1OUunf8eewrPtM69qpnW5dITjMVcMHS davide@comet"
    ];
    shell = pkgs.fish;
  };

}
