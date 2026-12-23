{ config, lib, pkgs, ... }:

let
    c={
        orange="rgba(255, 159, 28, 0.95)";
        cyan="rgba(63, 215, 255, 0.85)";
        amber="rgb(255, 200, 87)";
        text="rgb(220, 230, 242)";
        dim="rgb(107, 122, 144)";
        panel="rgba(10, 16, 30, 0.85)";
        red="rgb(239, 68, 68)";
    };

    lockHp=pkgs.writeShellScript "hyprlock-hp" ''
        cap=$(cat /sys/class/power_supply/BAT1/capacity 2>/dev/null || echo 0)
        if [ $cap -gt 50 ]; then
            color="#4ade80"
        elif [ $cap -gt 20 ]; then
            color="#facc15"
        else
            color="#ef4444"
        fi
        filled=$(((cap*20+50)/100))
        full=""
        rest=""
        for i in $(seq 20); do
            if [ $i -le $filled ]; then full="$full━"; else rest="$rest━"; fi
        done
        echo "<span foreground='$color'>HP $full</span><span foreground='#26324a'>$rest</span><span foreground='$color'>  $cap/100</span>"
    '';

    hyprlock="${config.programs.hyprlock.package}/bin/hyprlock";
    brightnessctl="${pkgs.brightnessctl}/bin/brightnessctl";
    loginctl="${pkgs.systemd}/bin/loginctl";
    systemctl="${pkgs.systemd}/bin/systemctl";
    pidof="${pkgs.procps}/bin/pidof";
    lock=pkgs.writeShellScriptBin "sao-lock" "${pidof} hyprlock || ${hyprlock}";
in
{
    programs.hyprlock={
        enable=true;
        settings={
            general={
                hide_cursor=true;
                ignore_empty_input=true;
                grace=0;
            };
            background=[{
                monitor="";
                path="screenshot";
                color="rgb(7, 11, 20)";
                blur_passes=3;
                blur_size=6;
                brightness=0.45;
                vibrancy=0.2;
            }];
            label=[
                {
                    monitor="";
                    text="$TIME";
                    font_family="Orbitron";
                    font_size=96;
                    color=c.amber;
                    position="0, 190";
                    halign="center";
                    valign="center";
                }
                {
                    monitor="";
                    text="cmd[update:60000] date '+%A %d %B' | tr a-z A-Z";
                    font_family="Lexend";
                    font_size=15;
                    color=c.dim;
                    position="0, 100";
                    halign="center";
                    valign="center";
                }
                {
                    monitor="";
                    text="WELCOME BACK, $USER";
                    font_family="Orbitron";
                    font_size=13;
                    color=c.cyan;
                    position="0, 30";
                    halign="center";
                    valign="center";
                }
                {
                    monitor="";
                    text="cmd[update:30000] ${lockHp}";
                    font_family="Orbitron";
                    font_size=12;
                    color=c.text;
                    position="0, 60";
                    halign="center";
                    valign="bottom";
                }
            ];
            input-field=[{
                monitor="";
                size="340, 48";
                position="0, -40";
                halign="center";
                valign="center";
                outline_thickness=2;
                outer_color="${c.orange} ${c.cyan} 45deg";
                inner_color=c.panel;
                font_color=c.text;
                font_family="Lexend";
                rounding=4;
                fade_on_empty=false;
                dots_size=0.25;
                dots_spacing=0.4;
                dots_center=true;
                #'##' is a literal # in hyprlang
                placeholder_text="<span foreground='##6b7a90'>LINK START</span>";
                check_color=c.cyan;
                fail_color=c.red;
                fail_text="ACCESS DENIED  ($ATTEMPTS)";
                capslock_color=c.amber;
            }];
        };
    };

    #started from hyprland.lua so it doesnt run under i3
    home.packages=[ pkgs.hypridle lock ];

    xdg.configFile."hypr/hypridle.conf".text=lib.hm.generators.toHyprconf {
        attrs={
            general={
                lock_cmd="${lock}/bin/sao-lock";
                before_sleep_cmd="${loginctl} lock-session";
            };
            listener=[
                {
                    timeout=300;
                    on-timeout="${brightnessctl} -s set 10%";
                    on-resume="${brightnessctl} -r";
                }
                {
                    timeout=600;
                    on-timeout="${loginctl} lock-session";
                }
                {
                    timeout=1800;
                    on-timeout="${systemctl} suspend";
                }
            ];
        };
    };
}
