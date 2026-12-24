{ pkgs, ... }:

{
    home.username="pitichicken";
    home.homeDirectory="/home/pitichicken";

    home.stateVersion="25.11";

    programs.bash.enable=true;
    programs.bash.initExtra=''
    export PATH="$HOME/.local/bin:$PATH"
'';
    #dotnetup puts itself in .bashrc otherwise
    home.sessionPath=[ "$HOME/.local/bin" "$HOME/.local/share/dotnetup/dotnet" "$HOME/.dotnetup" ];
    home.sessionVariables.DOTNET_ROOT="$HOME/.local/share/dotnetup/dotnet";

    home.packages=with pkgs; [
        wget
        tree
        man
        vim
        zip
        unzip

        firefox
        vscode
        kitty
        pavucontrol
        flameshot
        brightnessctl

        git
        nodejs_22
        powershell
        libsecret
    ];

    imports=[
        ./alacritty.nix
        ./git.nix
        ./shell.nix
        ./hyprland.nix
        ./waybar.nix
        ./fuzzel.nix
        ./mako.nix
        ./cursor.nix
        ./screenshot.nix
        ./lock.nix
        ./wallpaper.nix
        ./theme.nix
        ./eww.nix
    ];
}
