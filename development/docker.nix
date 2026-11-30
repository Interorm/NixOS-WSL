{ pkgs, ... }: {

    # Enable Docker
    virtualisation.docker = {
        enable = true;
        autoPrune.enable = true;
    };

    # Apply as standard
    virtualisation.oci-containers.backend = "docker";
    hardware.nvidia-container-toolkit.enable = true;
}