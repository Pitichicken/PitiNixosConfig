{ config, pkgs, ... }:

let
    terminal="alacritty -o font.size=13.2";

    saoStats=pkgs.writeShellScriptBin "sao-stats" ''
        level() {
            if [ $1 -gt 50 ]; then
                echo healthy
            elif [ $1 -gt 20 ]; then
                echo warning
            else
                echo critical
            fi
        }

        hp=$(cat /sys/class/power_supply/BAT1/capacity 2>/dev/null || echo 0)
        lv=$(awk '/^MemTotal/{t=$2} /^MemAvailable/{a=$2} END{printf "%d", a*100/t}' /proc/meminfo)
        name=$(echo ${config.home.username} | tr a-z A-Z)
        printf '{"name":"%s","lv":%d,"lvclass":"%s","hp":%d,"hpclass":"%s"}\n' $name $lv $(level $lv) $hp $(level $hp)
    '';

    #the sao_menu submap keeps the other binds off while the menu is open
    saoMenu=pkgs.writeShellScriptBin "sao-menu" ''
        open() {
            eww update sao_cat=""
            eww open-many sao-backdrop sao-menu && hyprctl dispatch 'hl.dsp.submap("sao_menu")' >/dev/null
        }

        close() {
            eww close sao-menu sao-backdrop 2>/dev/null
            eww update sao_cat=""
            hyprctl dispatch 'hl.dsp.submap("reset")' >/dev/null
        }

        run() {
            close
            setsid -f sh -c "$1" >/dev/null 2>&1
        }

        case "$1" in
        open)
            open
            ;;
        close)
            close
            ;;
        toggle)
            if eww active-windows 2>/dev/null | grep -q '^sao-menu'; then close; else open; fi
            ;;
        do)
            case "$2" in
            firefox) run firefox ;;
            code) run code ;;
            terminal) run "${terminal}" ;;
            launcher) run fuzzel ;;
            screenshot) run "sleep 0.4; sao-shot region" ;;
            volume) run pavucontrol ;;
            bluetooth) run blueman-manager ;;
            network) run "${terminal} -e nmtui" ;;
            rebuild) run "${terminal} -e /etc/nixos/rebuild-push.sh" ;;
            config) run "${terminal} --working-directory /etc/nixos" ;;
            reload) run "hyprctl reload" ;;
            lock) run sao-lock ;;
            suspend) run "systemctl suspend" ;;
            logout) run "hyprctl dispatch 'hl.dsp.exit()'" ;;
            reboot) run "systemctl reboot" ;;
            shutdown) run "systemctl poweroff" ;;
            *)
                echo "sao-menu: unknown action $2" >&2
                exit 1
                ;;
            esac
            ;;
        *)
            echo "usage: sao-menu open|close|toggle|do <action>" >&2
            exit 1
            ;;
        esac
    '';
in
{
    home.packages=[ saoStats saoMenu ];

    programs.eww={
        enable=true;
        yuckConfig=builtins.readFile ./eww/eww.yuck;
        scssConfig=builtins.readFile ./eww/eww.scss;
    };
}
