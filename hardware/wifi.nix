{
  # Enables wireless support via iwd.
  networking = {
    networkmanager.wifi.backend = "iwd";
    wireless.iwd = {
      enable = true;
      settings = {
        General = {
          # Options: "network" (per-SSID deterministic) or "once" (per-boot/session)
          AddressRandomization = "network";
          # Optional: "full" (all 48 bits, local bit set) or "nic" (keep vendor OUI, randomize last 24 bits)
          AddressRandomizationRange = "full";
        };
      };
    };
  };
}
