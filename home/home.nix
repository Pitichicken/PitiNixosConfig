{ pkgs, ... }:

{
  home.username = "pitichicken";
  home.homeDirectory = "/home/pitichicken";

  home.stateVersion = "25.11";
  
  programs.bash.enable = true;
  programs.bash.initExtra = ''
  export PATH="$HOME/.local/bin:$PATH"
'';
  # dotnetup: SDK + the dotnetup binary itself (replaces the block dotnetup injects into .bashrc)
  home.sessionPath = [ "$HOME/.local/bin" "$HOME/.local/share/dotnetup/dotnet" "$HOME/.dotnetup" ];
  home.sessionVariables.DOTNET_ROOT = "$HOME/.local/share/dotnetup/dotnet";

  home.packages = with pkgs; [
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
    fuzzel


    git
    nodejs_22
    powershell
    libsecret
  ];

  imports = [
    ./alacritty.nix
    ./git.nix
    ./shell.nix
    ./hyprland.nix
  ];
}
