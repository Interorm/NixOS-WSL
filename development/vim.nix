{ pkgs, ... }: {

    programs.neovim = {
        enable = true;
        defaultEditor = true;  
        
        viAlias = true;
        vimAlias = true;

        configure = {
            customRC = ''
                set number relativenumber
                set expandtab shiftwidth=4 tabstop=4
                set ignorecase smartcase
                set clipboard=unnamedplus
            '';

            packages.myPlugins = with pkgs.vimPlugins; {
                start = [
                    nvim-treesitter.withAllGrammars
                    telescope-nvim
                    vim-nix
                ];
            };
        };
    };
}
