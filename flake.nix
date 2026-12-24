
{
    description="Pitichicken NixOS configuration";

    inputs={
        nixpkgs.url="github:NixOS/nixpkgs/nixos-26.05";

        home-manager={
            url="github:nix-community/home-manager/release-26.05";
            inputs.nixpkgs.follows="nixpkgs";
        };

        lanzaboote={
            url="github:nix-community/lanzaboote/v1.2.0";
            inputs.nixpkgs.follows="nixpkgs";
        };
    };

    outputs={ nixpkgs, home-manager, lanzaboote, ... }: {
        nixosConfigurations.nixos=nixpkgs.lib.nixosSystem {
            system="x86_64-linux";

            modules=[
                ./configuration.nix
                home-manager.nixosModules.default
                lanzaboote.nixosModules.lanzaboote
            ];
        };
    };
}

