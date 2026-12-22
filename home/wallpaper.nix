{ pkgs, ... }:

{
    home.packages=[ pkgs.hyprpaper ];

    xdg.configFile."hypr/hyprpaper.conf".text=''
        splash=false

        wallpaper {
            monitor=
            path=${./images/background.png}
            fit_mode=cover
        }
    '';
}
