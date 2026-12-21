{ pkgs, ... }:

let
    saoShot=pkgs.writeShellScriptBin "sao-shot" ''
        export PATH=${pkgs.lib.makeBinPath [ pkgs.grim pkgs.slurp pkgs.satty pkgs.jq pkgs.coreutils ]}:$PATH
        mkdir -p ~/Pictures/Screenshots
        scale=$(hyprctl monitors -j 2>/dev/null | jq -r '.[] | select(.focused) | .scale' 2>/dev/null)
        [ -z "$scale" ] && scale=1

        case "''${1:-region}" in
        full)
            grim - | satty --filename - --fullscreen --input-scale $scale
            ;;
        region)
            geom=$(slurp -b '#070b1499' -c '#ff9f1cff' -s '#ff9f1c1a' -w 2) || exit 0
            grim -g "$geom" - | satty --filename - --input-scale $scale
            ;;
        *)
            echo "usage: sao-shot [region|full]" >&2
            exit 1
            ;;
        esac
    '';
in
{
    home.packages=[ saoShot pkgs.wl-clipboard ];

    programs.satty={
        enable=true;
        settings={
            general={
                early-exit=true;
                corner-roundness=4;
                initial-tool="arrow";
                copy-command="wl-copy";
                annotation-size-factor=1;
                output-filename="~/Pictures/Screenshots/SAO_%Y-%m-%d_%H-%M-%S.png";
                save-after-copy=false;
                no-window-decoration=true;
                #enter copies and quits, ctrl+s saves
                actions-on-enter=[ "save-to-clipboard" "exit" ];
                actions-on-escape=[ "exit" ];
            };
            font={
                family="Lexend";
                style="Regular";
            };
            color-palette={
                palette=[ "#ff9f1c" "#ffc857" "#3fd7ff" "#4ade80" "#ef4444" "#dce6f2" ];
                custom=[ "#ff9f1c" "#ffc857" "#3fd7ff" "#4ade80" "#ef4444" "#dce6f2" ];
            };
        };
    };
}
