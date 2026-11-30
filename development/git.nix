{ pkgs, ... }: {

    programs.git = {
        enable = true;
        lfs.enable = true;

        settings.user = {
            name = "Karl-Henrik Lohmann";
            email = "karlhenrik.lohmann@stud.uni-goettingen.de";
        };

        config = {
            core.sshCommand = "/mnt/c/Windows/System32/OpenSSH/ssh.exe";
        };
    };
}