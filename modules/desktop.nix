{ config, pkgs, ... }:

let
    xsessionWrapper=pkgs.writeShellScriptBin "xsession-wrapper" ''
        exec ${pkgs.xinit}/bin/startx "$@" -- -config /etc/X11/xorg.conf
    '';

    #only the intel igpu, nvidia init sometimes hangs at boot and hyprland got a black screen
    hyprlandSession=pkgs.writeShellScriptBin "hyprland-session" ''
        if [ -e /dev/dri/igpu ]; then
            export AQ_DRM_DEVICES=/dev/dri/igpu
        fi
        exec ${config.programs.hyprland.package}/bin/start-hyprland "$@"
    '';

    #without the uwsm entry, it cant work since uwsm is off
    waylandSessions=pkgs.writeTextDir "share/wayland-sessions/hyprland.desktop" ''
        [Desktop Entry]
        Name=Hyprland
        Comment=An intelligent dynamic tiling Wayland compositor
        Exec=${hyprlandSession}/bin/hyprland-session
        Type=Application
        DesktopNames=Hyprland
    '';
in
{
    services.xserver={
        enable=true;

        windowManager.i3.enable=true;

        xkb={
            layout="fr";
            variant="";
        };
    };
    services.xserver.exportConfiguration=true;
    services.libinput.enable=true;

    #pam for hyprlock
    programs.hyprlock.enable=true;

    programs.hyprland={
        enable=true;
        withUWSM=false;
        xwayland.enable=true;
    };

    xdg.portal={
        enable=true;
        extraPortals=[
            pkgs.xdg-desktop-portal-gtk
        ];
    };

    services.displayManager.enable=true;
    services.greetd={
        enable=true;
        settings={
            default_session={
                command=''
                    ${pkgs.tuigreet}/bin/tuigreet \
                        --time \
                        --remember \
                        --remember-session \
                        --sessions ${waylandSessions}/share/wayland-sessions \
                        --xsessions ${config.services.displayManager.sessionData.desktops}/share/xsessions \
                        --xsession-wrapper "${xsessionWrapper}/bin/xsession-wrapper"
                '';
                user="greeter";
            };
        };
    };

    #cardN can change between boots and the by-path name has a : which AQ_DRM_DEVICES splits on
    services.udev.extraRules=''
        SUBSYSTEM=="drm", KERNEL=="card[0-9]*", KERNELS=="0000:00:02.0", DRIVERS=="i915", SYMLINK+="dri/igpu"
    '';

    environment.systemPackages=with pkgs; [
        hyprlandSession
        xinit
        xf86inputlibinput
        xev
        dmenu
    ];

    environment.sessionVariables.NIXOS_OZONE_WL="1";
}
