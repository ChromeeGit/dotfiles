{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nix-maid.url = "git+https://codeberg.org/viperML/nix-maid.git";
    zen-browser.url = "github:youwen5/zen-browser-flake";
    skwd-wall.url = "github:liixini/skwd-wall/nix";
  };

  outputs = { self, nixpkgs, nix-maid, ... }@inputs: {
    nixosConfigurations = {
     desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        nix-maid.nixosModules.default
        ./hosts/desktop
	./common.nix
      ];
    };

      laptop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        nix-maid.nixosModules.default
        ./hosts/laptop
	./common.nix
	];
      };
    };
  };
}
