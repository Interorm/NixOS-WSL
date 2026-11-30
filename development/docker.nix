{ pkgs, ... }: {
    virtualisation.docker = {
        enable = true;
        autoPrune.enable = true;
    };

    # Set as standard and allow for main user
    virtualisation.oci-containers.backend = "docker";
    users.users.nixos.extraGroups = [ "docker" ];
}