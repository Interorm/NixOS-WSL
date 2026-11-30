{ pkgs, ... }: {

    programs.git = {
        enable = true;
        lfs.enable = true;

        config = {
            user.name = "Karl-Henrik Lohmann";
            user.email = "karlhenrik.lohmann@stud.uni-goettingen.de";
            core.sshCommand = "/mnt/c/Windows/System32/OpenSSH/ssh.exe";
        };
    };
}