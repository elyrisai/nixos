{
  description = "NixOS : Flakes";

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.nix = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs system; };
        modules = [
          ./system
          inputs.hosts.nixosModule
          # nur.modules.nixos.default
          inputs.qylock.nixosModules.default
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.sai = ./home;
            home-manager.backupFileExtension = "backup";
          }
        ];
      };
    };

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    degoog = {
      url = "github:degoog-org/degoog";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland.url = "github:elyrisai/Hyprland/f076bd91896d0b268d671c9160e5c2ca9a34c09c";
    hyprliquid.url = "github:zaregototsukai/hyprliquid";
    gloview = {
      url = "github:fedsfarm/gloview";
      inputs.hyprland.follows = "hyprland";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hosts = {
      url = "github:elyrisai/hosts";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nur = {
    #   url = "github:nix-community/NUR";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    noctalia = {
      url = "github:elyrisai/noctalia/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole.url = "github:elyrisai/luciole";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    qylock.url = "github:elyrisai/qylock";

    # brave.url = "github:Daniel-42-z/brave-origin-flake";

    zen-browser = {
      url = "github:elyrisai/zen-browser-flake/";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
  };
}
