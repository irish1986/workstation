# workstation

My NixOS machines, deployed from this repo by [Comin](https://github.com/nlewo/comin).

- `flake.nix`: inputs and the list of machines
- `common.nix`: settings shared by every machine
- `hosts/<name>.nix`: settings for one machine

First deployment on a machine:

    nixos-rebuild switch --sudo --flake .#<name>

After that, pushing to `main` deploys to every machine, and pushing to
`testing-<name>` tries a change on one machine only.
