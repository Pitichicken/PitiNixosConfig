{ config, pkgs, ... }:

{
    gtk={
        enable=true;
        theme={
            name="adw-gtk3-dark";
            package=pkgs.adw-gtk3;
        };
        iconTheme={
            name="Papirus-Dark";
            package=pkgs.papirus-icon-theme;
        };
        gtk4.theme=config.gtk.theme;
        font={
            name="Lexend";
            size=10;
        };
    };

    #gtk4 and firefox read this for dark mode
    dconf.settings."org/gnome/desktop/interface"={
        color-scheme="prefer-dark";
        gtk-theme="adw-gtk3-dark";
        icon-theme="Papirus-Dark";
    };

    qt={
        enable=true;
        platformTheme.name="adwaita";
        style.name="adwaita-dark";
    };
}
