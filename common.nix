# Shared by every machine.
{ pkgs, ... }:
{
  services.comin = {
    enable = true;
    remotes = [
      {
        name = "origin";
        url = "https://github.com/irish1986/workstation.git";
        branches.main.name = "main";
      }
    ];
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = with pkgs; [
    git
    gh
    vim
  ];
}
