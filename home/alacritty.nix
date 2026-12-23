{ ... }:

{
    programs.alacritty={
        enable=true;

        settings={
            window={
                dimensions={
                    columns=100;
                    lines=28;
                };

                padding={
                    x=15;
                    y=15;
                };

                decorations="None";

                opacity=0.8;
            };

            font={
                normal={
                    family="monospace";
                    style="Regular";
                };

                bold={
                    family="monospace";
                    style="Bold";
                };

                size=11.0;
            };

            colors={

                primary={
                    background="#0a101e";
                    foreground="#dce6f2";
                };

                cursor={
                    text="#0a101e";
                    cursor="#ff9f1c";
                };

                selection={
                    text="CellForeground";
                    background="#1e3a5f";
                };

                normal={
                    black="#0a101e";
                    red="#ef4444";
                    green="#4ade80";
                    yellow="#facc15";
                    blue="#5aa0ff";
                    magenta="#c084fc";
                    cyan="#3fd7ff";
                    white="#c8d3e0";
                };

                bright={
                    black="#3a4a63";
                    red="#ff6b6b";
                    green="#6ee7a0";
                    yellow="#ffc857";
                    blue="#7cc3ff";
                    magenta="#d8a8ff";
                    cyan="#8be9ff";
                    white="#ffffff";
                };
            };
        };
    };
}
