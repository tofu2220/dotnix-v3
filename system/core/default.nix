{ ... }:

{
  imports = [
    ./boot.nix
    ./locale.nix
    ./networking.nix
    # ./nix-ld.nix # disable cuz no reason to use (for now)
    ./nix-settings.nix
  ];
}
