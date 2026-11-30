{ config, lib, pkgs, ... }:

{   
    # Standard WSL settings
    wsl = {
        enable = true;
        defaultUser = "nixos";
    };
    programs.nix-ld.enable = true;


    # Actual programs
    nixpkgs.config.allowUnfree = true;

    imports = [ 
        ./development
    ];


    system.stateVersion = "26.05";
}