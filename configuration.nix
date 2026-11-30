{ config, lib, pkgs, ... }:

{
    nixpkgs.config.allowUnfree = true;

    imports = [ 
        <nixos-wsl/modules> 

        ./development
    ];
    
    # Standard WSL settings
    wsl = {
        enable = true;
        defaultUser = "root";
    };
    programs.nix-ld.enable = true;

    system.stateVersion = "26.05";
}