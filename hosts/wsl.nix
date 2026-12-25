# NixOS on WSL2.
{
  networking.hostName = "wsl";

  wsl = {
    enable = true;
    defaultUser = "nixos";
  };

  # Set once at install time, do not bump on upgrades.
  system.stateVersion = "26.11";
}
