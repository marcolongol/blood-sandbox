{
  description = "blood-sandbox: a place to try out the Blood programming language";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    omninix = {
      url = "github:marcolongol/omninix/release-26.11";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        systems.follows = "systems";
      };
    };

    systems.url = "github:nix-systems/default/future-26.11";

    # nixpkgs won't take Blood while it's pre-alpha, so a community flake provides it.
    blood-nix = {
      url = "github:grisetio/blood-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    blood-nix,
    flake-parts,
    omninix,
    systems,
    ...
  } @ inputs:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = import systems;

      imports = [
        omninix.flakeModules.default
        ./modules/flake
      ];

      omninix = {
        # Each directory in packages/ becomes packages.<system>.<name>
        packagesDir = ./packages;
        overlaysDir = ./overlays;
        # Adds pkgs.blood and pkgs.buildBloodPackage
        extraOverlays.blood = blood-nix.overlays.default;
      };
    };
}
