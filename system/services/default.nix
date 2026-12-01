{ ... }:

{
  imports = [
    ./audio.nix
    ./graphics.nix
    ./podman.nix
    # ./power.nix # noctalia solve this
    ./zapret.nix
  ];
}
