{ pkgs, ... }:

{
    home.packages=[ pkgs.libnotify ];

    services.mako={
        enable=true;
        settings={
            anchor="top-right";
            layer="overlay";
            margin="54,12";
            width=360;
            padding="12,16";
            max-visible=4;
            sort="-time";
            default-timeout=6000;
            font="Lexend 11";
            background-color="#0a101ee6";
            text-color="#dce6f2";
            border-color="#3fd7ff";
            border-size=2;
            border-radius=4;
            progress-color="over #ff9f1c55";
            icons=true;
            max-icon-size=40;
            markup=true;
            format="<b><span foreground='#ffc857'>%s</span></b>\\n%b";

            "urgency=low"={
                border-color="#6b7a90";
            };
            "urgency=critical"={
                border-color="#ef4444";
                default-timeout=0;
                format="<b><span foreground='#ef4444'>⚠ %s</span></b>\\n%b";
            };
        };
    };
}
