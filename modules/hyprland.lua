-- Monitor
hl.monitor({
    output = "DP-3",
    mode = "3840x2160@60",
    position = "0x0",
    scale = 1.5,
})

-- General appearance and layout
hl.config({
    render = {
        cm_auto_hdr = 0,
    },

    general = {
        gaps_in = 5,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = "rgba(7851a9ff)",
            inactive_border = "rgba(444444aa)",
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 6,
        blur = {
            enabled = true,
            size = 8,
            passes = 2,
        },
        shadow = {
            enabled = true,
            range = 12,
            render_power = 4,
        },
    },

    animations = {
        enabled = false,
    },

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        touchpad = {
            natural_scroll = false,
        },
        sensitivity = 0,
    },

    xwayland = {
        force_zero_scaling = true,
    },
})

-- Startup commands
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("qs --daemonize")
    hl.exec_cmd("lxqt-policykit-agent")
end)
