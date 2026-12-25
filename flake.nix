{
  description = "My NixOS workstations, deployed by Comin";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    comin = {
      url = "github:nlewo/comin/v0.15.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nixos-wsl, comin, ... }: {
    # One entry per machine. The name must match its networking.hostName.
    nixosConfigurations.wsl = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        comin.nixosModules.comin
        nixos-wsl.nixosModules.default
        ./common.nix
        ./hosts/wsl.nix
      ];
    };
  };
}
