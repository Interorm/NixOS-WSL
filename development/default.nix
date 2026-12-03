{ ... }: {
    imports = [
        ./docker.nix
        ./git.nix
        ./direnv.nix
        ./utils.nix
        ./openssh.nix
        ./claude-code.nix
        ./vim.nix
    ];
}