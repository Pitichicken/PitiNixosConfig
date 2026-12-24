{ ... }:

{
    programs.bash={
        enable=true;
        shellAliases={
            ll="ls -lah";
            la="ls -A";

            rebuild="/etc/nixos/rebuild-push.sh";
            update="sudo nix flake update --flake /etc/nixos";
            nix-clean="sudo nix-collect-garbage -d";
        };

        initExtra=''
            PS1='\n\[\033[1;36m\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\$\[\033[0m\] '
        '';
    };
}
