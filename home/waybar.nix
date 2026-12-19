{ config, pkgs, ... }:

let
    c={
        panel="rgba(10, 16, 30, 0.78)";
        line="rgba(63, 215, 255, 0.28)";
        orange="#ff9f1c";
        amber="#ffc857";
        cyan="#3fd7ff";
        text="#dce6f2";
        dim="#6b7a90";
        green="#4ade80";
        yellow="#facc15";
        red="#ef4444";
    };

    #lv=free ram, hp=battery
    hpBar=pkgs.writeShellScript "waybar-hp" ''
        bat=/sys/class/power_supply/BAT1
        cap=$(cat $bat/capacity 2>/dev/null || echo 0)
        status=$(cat $bat/status 2>/dev/null || echo Unknown)
        filled=$(((cap*20+50)/100))
        empty=$((20-filled))
        if [ $cap -gt 50 ]; then
            class=healthy
            color="${c.green}"
        elif [ $cap -gt 20 ]; then
            class=warning
            color="${c.yellow}"
        else
            class=critical
            color="${c.red}"
        fi
        full=""
        rest=""
        [ $filled -gt 0 ] && full=$(printf '━%.0s' $(seq $filled))
        [ $empty -gt 0 ] && rest=$(printf '━%.0s' $(seq $empty))
        charge=""
        [ "$status" = Charging ] && charge=" <span foreground='${c.cyan}'>󱐋</span>"

        read -r used total < <(awk '/^MemTotal/{t=$2} /^MemAvailable/{a=$2} END{print t-a, t}' /proc/meminfo)
        ram=$((used*100/total))
        lv=$((100-ram))
        gib=$(awk -v u=$used -v t=$total 'BEGIN{printf "%.1f / %.1f GiB", u/1048576, t/1048576}')
        if [ $lv -gt 50 ]; then
            lvcolor="${c.green}"
        elif [ $lv -gt 20 ]; then
            lvcolor="${c.amber}"
        else
            lvcolor="${c.red}"
        fi

        name=$(echo ${config.home.username} | tr a-z A-Z)
        text="<span foreground='${c.text}'>$name</span>  <span foreground='$lvcolor'>Lv.$lv</span>  <span foreground='$color'>HP $full</span><span foreground='#26324a'>$rest</span>  <span foreground='$color'>$cap/100</span>$charge"
        printf '{"text":"%s","class":"%s","tooltip":"HP: battery %s%% (%s)\\nLv: %s (RAM used %s%%, %s)"}\n' \
            "$(echo "$text" | sed 's/"/\\"/g')" $class $cap "$status" $lv $ram "$gib"
    '';
in
{
    home.packages=[
        pkgs.orbitron
        pkgs.lexend
        pkgs.nerd-fonts.symbols-only
    ];
    fonts.fontconfig.enable=true;

    programs.waybar={
        enable=true;
        settings.main={
            layer="top";
            position="top";
            height=34;
            margin-top=8;
            margin-left=12;
            margin-right=12;
            spacing=8;
            modules-left=[ "custom/hp" ];
            modules-center=[ "ext/workspaces" ];
            modules-right=[ "tray" "bluetooth" "network" "wireplumber" "clock" ];

            "custom/hp"={
                exec="${hpBar}";
                return-type="json";
                interval=5;
                escape=false;
            };
            #not hyprland/workspaces, it clicks with the old dispatch syntax that the lua config rejects
            "ext/workspaces"={
                format="F{name}";
                on-click="activate";
                sort-by-name=true;
                sort-by-id=false;
            };
            tray={
                icon-size=14;
                spacing=8;
            };
            bluetooth={
                format="󰂯";
                format-off="󰂲";
                format-connected="󰂱 {num_connections}";
                tooltip-format-connected="{device_enumerate}";
                tooltip-format-enumerate-connected="{device_alias}";
                on-click="blueman-manager";
            };
            network={
                format-wifi="󰖩 {essid}";
                format-ethernet="󰈀 {ipaddr}";
                format-disconnected="󰖪 offline";
                tooltip-format="{ifname} · {ipaddr} · {signalStrength}%";
                on-click="alacritty --class wifi-picker -o font.size=13.2 -e nmtui connect";
            };
            wireplumber={
                format="{icon} {volume}%";
                format-muted="󰝟 mute";
                format-icons=[ "󰕿" "󰖀" "󰕾" ];
                on-click="pavucontrol";
            };
            clock={
                format="{:%H:%M}";
                format-alt="{:%a %d %b  %H:%M}";
                tooltip-format="<tt>{calendar}</tt>";
            };
        };

        style=''
            * {
                font-family: "Lexend", "Symbols Nerd Font";
                font-size: 12px;
                min-height: 0;
                border: none;
                border-radius: 0;
            }
            window#waybar {
                background: transparent;
                color: ${c.text};
            }
            tooltip {
                background: ${c.panel};
                border: 1px solid ${c.line};
                border-radius: 4px;
            }

            #custom-hp, #workspaces, #tray, #bluetooth, #network, #wireplumber, #clock {
                background: ${c.panel};
                border: 1px solid ${c.line};
                border-radius: 4px;
                padding: 0 12px;
            }

            #custom-hp {
                font-family: "Orbitron", "Symbols Nerd Font";
                font-size: 11px;
                letter-spacing: 1px;
                border-left: 3px solid ${c.green};
            }
            #custom-hp.warning {
                border-left-color: ${c.yellow};
            }
            #custom-hp.critical {
                border-left-color: ${c.red};
                animation: blink 1s ease-in-out infinite alternate;
            }
            @keyframes blink {
                to {
                    background: rgba(239, 68, 68, 0.25);
                }
            }

            #workspaces {
                padding: 0 4px;
            }
            #workspaces button {
                font-family: "Orbitron";
                font-size: 11px;
                color: ${c.dim};
                padding: 0 10px;
                background: transparent;
                border-bottom: 2px solid transparent;
                transition: all 150ms ease;
            }
            #workspaces button:hover {
                color: ${c.cyan};
                background: rgba(63, 215, 255, 0.08);
                box-shadow: none;
            }
            #workspaces button.active {
                color: ${c.orange};
                border-bottom: 2px solid ${c.orange};
                background: rgba(255, 159, 28, 0.10);
            }
            #workspaces button.urgent {
                color: ${c.red};
            }

            #bluetooth, #network, #wireplumber {
                color: ${c.cyan};
            }
            #network.disconnected, #wireplumber.muted, #bluetooth.off {
                color: ${c.dim};
            }
            #clock {
                font-family: "Orbitron";
                color: ${c.amber};
                letter-spacing: 1px;
            }
        '';
    };
}
