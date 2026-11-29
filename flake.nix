{
  description = "Home Manager dotfiles";

  inputs = {
    nixpkgs.url = "tarball+https://channels.nixos.org/nixpkgs-26.05-darwin/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    {
      homeConfigurations.${builtins.getEnv "USER"} = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${builtins.currentSystem};
        modules = [ ./home.nix ];
      };
    };
}
