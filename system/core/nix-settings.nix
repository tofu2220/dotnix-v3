{ ... }:

{
  nixpkgs.config.allowUnfree = true;

  nix = {
    settings = {
      # Enable flakes and new nix command
      experimental-features = [ "nix-command" "flakes" ];

      # Optimise storage automatically
      auto-optimise-store = true;

      # Binary cache configuration
      # extra-substituters = [
      #   "https://nix-community.cachix.org"
      # ];

      # extra-trusted-public-keys = [
      #   "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      # ];
    };

    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 7d";
    };
  };
}
