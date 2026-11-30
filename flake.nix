{
    description = "NixOS-WSL configuration";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    };

    outputs = { self, nixpkgs, nixos-wsl, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        specialArgs = { inherit nixpkgs; };
        modules = [
            nixos-wsl.nixosModules.default
            ./configuration.nix
        ];
    };
    };
}