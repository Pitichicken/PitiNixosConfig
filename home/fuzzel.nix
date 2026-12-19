{ ... }:

{
    programs.fuzzel={
        enable=true;
        settings={
            main={
                font="Lexend:size=12";
                prompt="\"▸ \"";
                terminal="alacritty -e";
                layer="overlay";
                icons-enabled=true;
                width=36;
                lines=10;
                horizontal-pad=20;
                vertical-pad=14;
                inner-pad=10;
                line-height=24;
                letter-spacing=0.5;
            };
            #rrggbbaa
            colors={
                background="0a101ee6";
                text="dce6f2ff";
                prompt="ff9f1cff";
                placeholder="6b7a90ff";
                input="dce6f2ff";
                match="3fd7ffff";
                selection="ff9f1c33";
                selection-text="ffc857ff";
                selection-match="ff9f1cff";
                border="3fd7ff66";
            };
            border={
                width=1;
                radius=4;
            };
        };
    };
}
