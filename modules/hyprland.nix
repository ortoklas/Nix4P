{ config, pkgs, ... }:

{
wayland.windowManager.hyprland = {
enable = true;
configType = "hyprlang";

settings = {
  exec-once = [
    "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
    "awww-daemon"
    "qs --daemonize"
    "lxqt-policykit-agent"
  ];

  monitor = [
    "DP-3,3840x2160@60,0x0,1.5"
  ];

  general = {
    gaps_in = 5;
    gaps_out = 8;
    border_size = 2;
    "col.active_border" = "rgba(7851a9ff)";
    "col.inactive_border" = "rgba(444444aa)";
    resize_on_border = true;
    allow_tearing = false;
    layout = "dwindle";
  };

  decoration = {
    rounding = 6;

    blur = {
      enabled = true;
      size = 8;
      passes = 2;
    };

    shadow = {
      enabled = true;
      range = 12;
      render_power = 6;
    };
  };

  animations = {
    enabled = false;
  };

  input = {
    kb_layout = "us";
    follow_mouse = 1;

    touchpad = {
      natural_scroll = false;
    };

    sensitivity = 0;
  };

  xwayland = {
    force_zero_scaling = true;
  };
};

};
}
