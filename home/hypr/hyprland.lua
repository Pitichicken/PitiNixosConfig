hl.monitor({ output="", mode="preferred", position="auto", scale=1.25 })

--13.2 at scale 1.25 is the old 11 at 1.5
local terminal="alacritty -o font.size=13.2"
local menu="fuzzel"
local mainMod="SUPER"

hl.on("hyprland.start", function()
    --waybar comes back if it crashes
    hl.exec_cmd("sh -c 'while true; do waybar; sleep 1; done'")
    hl.exec_cmd("mako")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("eww daemon")
end)

hl.env("XCURSOR_THEME", "SAO-Swords")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "SAO-Swords")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
    general={
        gaps_in=4,
        gaps_out=12,
        border_size=2,
        col={
            active_border={ colors={ "rgba(ff9f1cff)", "rgba(ffc857ff)", "rgba(3fd7ffcc)" }, angle=135 },
            inactive_border="rgba(3fd7ff26)",
        },
        resize_on_border=false,
        allow_tearing=false,
        layout="dwindle",
    },
    decoration={
        rounding=4,
        rounding_power=2,
        active_opacity=1.0,
        inactive_opacity=0.92,
        shadow={
            enabled=true,
            range=14,
            render_power=2,
            color="rgba(ff9f1c40)",
            color_inactive="rgba(00000000)",
        },
        blur={
            enabled=true,
            size=6,
            passes=3,
            vibrancy=0.2,
            noise=0.02,
        },
    },
    animations={
        enabled=true,
    },
    dwindle={
        preserve_split=true,
    },
    master={
        new_status="master",
    },
    scrolling={
        fullscreen_on_one_column=true,
    },
    misc={
        force_default_wallpaper=0,
        disable_hyprland_logo=true,
        disable_splash_rendering=true,
        background_color="rgb(070b14)",
    },
    input={
        kb_layout="fr",
        follow_mouse=1,
        sensitivity=0,
        touchpad={
            natural_scroll=false,
        },
    },
})

hl.curve("easeOutQuint", { type="bezier", points={ {0.23, 1}, {0.32, 1} } })
hl.curve("easeInOutCubic", { type="bezier", points={ {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear", { type="bezier", points={ {0, 0}, {1, 1} } })
hl.curve("almostLinear", { type="bezier", points={ {0.5, 0.5}, {0.75, 1} } })
hl.curve("quick", { type="bezier", points={ {0.15, 0}, {0.1, 1} } })
hl.curve("easy", { type="spring", mass=1, stiffness=71.2633, dampening=15.8273644 })

hl.animation({ leaf="global", enabled=true, speed=10, bezier="default" })
hl.animation({ leaf="border", enabled=true, speed=5.39, bezier="easeOutQuint" })
hl.animation({ leaf="windows", enabled=true, speed=4.79, spring="easy" })
hl.animation({ leaf="windowsIn", enabled=true, speed=4.1, spring="easy", style="popin 87%" })
hl.animation({ leaf="windowsOut", enabled=true, speed=1.49, bezier="linear", style="popin 87%" })
hl.animation({ leaf="fadeIn", enabled=true, speed=1.73, bezier="almostLinear" })
hl.animation({ leaf="fadeOut", enabled=true, speed=1.46, bezier="almostLinear" })
hl.animation({ leaf="fade", enabled=true, speed=3.03, bezier="quick" })
hl.animation({ leaf="layers", enabled=true, speed=3.81, bezier="easeOutQuint" })
hl.animation({ leaf="layersIn", enabled=true, speed=4, bezier="easeOutQuint", style="fade" })
hl.animation({ leaf="layersOut", enabled=true, speed=1.5, bezier="linear", style="fade" })
hl.animation({ leaf="fadeLayersIn", enabled=true, speed=1.79, bezier="almostLinear" })
hl.animation({ leaf="fadeLayersOut", enabled=true, speed=1.39, bezier="almostLinear" })
hl.animation({ leaf="workspaces", enabled=true, speed=1.94, bezier="almostLinear", style="fade" })
hl.animation({ leaf="workspacesIn", enabled=true, speed=1.21, bezier="almostLinear", style="fade" })
hl.animation({ leaf="workspacesOut", enabled=true, speed=1.94, bezier="almostLinear", style="fade" })
hl.animation({ leaf="zoomFactor", enabled=true, speed=7, bezier="quick" })

hl.gesture({ fingers=3, direction="horizontal", action="workspace" })

hl.bind(mainMod.." + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod.." + D", hl.dsp.exec_cmd(menu))
hl.bind("Print", hl.dsp.exec_cmd("sao-shot region"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("sao-shot full"))
hl.bind(mainMod.." + Escape", hl.dsp.exec_cmd("sao-lock"))
hl.bind(mainMod.." + L", hl.dsp.exec_cmd("sao-lock"))
hl.bind(mainMod.." + Tab", hl.dsp.exec_cmd("sao-menu toggle"))
hl.bind(mainMod.." + SHIFT + Q", hl.dsp.window.close())

local dirs={
    { "J", "left" }, { "K", "down" }, { "L", "up" }, { "M", "right" },
    { "left", "left" }, { "down", "down" }, { "up", "up" }, { "right", "right" },
}
for _, d in ipairs(dirs) do
    --mod+l locks, mod+up still focuses up
    if d[1]~="L" then
        hl.bind(mainMod.." + "..d[1], hl.dsp.focus({ direction=d[2] }))
    end
    hl.bind(mainMod.." + SHIFT + "..d[1], hl.dsp.window.move({ direction=d[2] }))
end

hl.bind(mainMod.." + H", hl.dsp.layout("preselect r"))
hl.bind(mainMod.." + V", hl.dsp.layout("preselect d"))
hl.bind(mainMod.." + F", hl.dsp.window.fullscreen({ mode="fullscreen", action="toggle" }))
hl.bind(mainMod.." + S", hl.dsp.group.toggle())
hl.bind(mainMod.." + Z", hl.dsp.group.toggle())
hl.bind(mainMod.." + E", hl.dsp.layout("togglesplit"))
hl.bind(mainMod.." + SHIFT + space", hl.dsp.window.float({ action="toggle" }))

--like i3, switch focus between tiled and floating windows
hl.bind(mainMod.." + space", function()
    local win=hl.get_active_window()
    local ws=hl.get_active_workspace()
    if not ws then return end
    local targets=hl.get_windows({ workspace=ws.id, floating=not (win and win.floating), mapped=true })
    if targets[1] then
        hl.dispatch(hl.dsp.focus({ window=targets[1] }))
    end
end)

--code:10 to code:19 are the 1 to 0 keys, works with azerty
for i=1, 10 do
    local key="code:"..(9+i)
    hl.bind(mainMod.." + "..key, hl.dsp.focus({ workspace=i }))
    hl.bind(mainMod.." + SHIFT + "..key, hl.dsp.window.move({ workspace=i, follow=false }))
end

hl.bind(mainMod.." + SHIFT + C", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod.." + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod.." + SHIFT + E", hl.dsp.exit())

hl.bind(mainMod.." + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    local steps={
        { "J", -20, 0 }, { "K", 0, 20 }, { "L", 0, -20 }, { "M", 20, 0 },
        { "left", -20, 0 }, { "down", 0, 20 }, { "up", 0, -20 }, { "right", 20, 0 },
    }
    for _, s in ipairs(steps) do
        hl.bind(s[1], hl.dsp.window.resize({ x=s[2], y=s[3], relative=true }), { repeating=true })
    end
    hl.bind("Return", hl.dsp.submap("reset"))
    hl.bind("Escape", hl.dsp.submap("reset"))
    hl.bind(mainMod.." + R", hl.dsp.submap("reset"))
end)

--sao menu is open, only escape and mod+tab do something
hl.define_submap("sao_menu", function()
    hl.bind("Escape", hl.dsp.exec_cmd("sao-menu close"))
    hl.bind(mainMod.." + Tab", hl.dsp.exec_cmd("sao-menu close"))
end)

hl.bind(mainMod.." + mouse:272", hl.dsp.window.drag(), { mouse=true })
hl.bind(mainMod.." + mouse:273", hl.dsp.window.resize(), { mouse=true })
hl.bind(mainMod.." + mouse_down", hl.dsp.focus({ workspace="e+1" }))
hl.bind(mainMod.." + mouse_up", hl.dsp.focus({ workspace="e-1" }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked=true, repeating=true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked=true, repeating=true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked=true, repeating=true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked=true, repeating=true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked=true, repeating=true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked=true, repeating=true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked=true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked=true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked=true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked=true })

hl.window_rule({
    name="suppress-maximize-events",
    match={ class=".*" },
    suppress_event="maximize",
})
hl.window_rule({
    name="fix-xwayland-drags",
    match={ class="^$", title="^$", xwayland=true, float=true, fullscreen=false, pin=false },
    no_focus=true,
})
hl.window_rule({
    name="move-hyprland-run",
    match={ class="hyprland-run" },
    move="20 monitor_h-120",
    float=true,
})
hl.window_rule({
    name="satty-float",
    match={ class="^com.gabm.satty$" },
    float=true,
    center=true,
})
hl.window_rule({
    name="wifi-picker",
    match={ class="^wifi-picker$" },
    float=true,
    size="720 520",
    center=true,
})

for _, ns in ipairs({ "waybar", "launcher", "notifications" }) do
    hl.layer_rule({
        name=ns.."-blur",
        match={ namespace="^"..ns.."$" },
        blur=true,
        ignore_alpha=0.1,
    })
end
hl.layer_rule({
    name="sao-backdrop-blur",
    match={ namespace="^sao-backdrop$" },
    blur=true,
})
hl.layer_rule({
    name="sao-menu-style",
    match={ namespace="^sao-menu$" },
    blur=true,
    ignore_alpha=0.1,
    animation="slide left",
})
