{ pkgs, ... }: {
    environment.systemPackages = with pkgs; [
        uv nodejs
        pciutils iputils btop
        tmux
        yazi gdu
    ];
}