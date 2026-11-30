# Nix4P

> A simple Hyprland + Quickshell starting point for NixOS using Home Manager.

![Nix4P Screenshot](assets/screenshot.png)

---

# Welcome

Nix4P is my personal Home Manager configuration that I'm sharing with the community.

It was built as a clean starting point for anyone interested in trying **Hyprland** and **Quickshell** on NixOS.

The goal is to keep things simple, understandable, and easy to customize without turning the desktop into a complicated appliance.

Whether this is your first Hyprland installation or you're simply looking for ideas, Nix4P gives you a working starting point.

Nix4P is a **Home Manager configuration for NixOS**.

You'll need:

- NixOS
- Home Manager
- Hyprland
- A basic understanding of editing configuration files

---

# Before You Begin

Nix4P uses NixOS channels rather than flakes.

Choose matching NixOS and Home Manager channels.

### Stable

```bash
sudo nix-channel --add https://nixos.org/channels/nixos-26.05 nixos
sudo nix-channel --add https://github.com/nix-community/home-manager/archive/release-26.05.tar.gz home-manager
```

### Unstable

```bash
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos
sudo nix-channel --add https://github.com/nix-community/home-manager/archive/master.tar.gz home-manager
```

After changing channels, update them.

Update the system channels:

```bash
sudo nix-channel --update
```

Update your user channels:

```bash
nix-channel --update
```

Nix4P does not use flakes.

---

## Check Your Username

Before building, make sure the username in Nix4P matches your system user.

Edit `home.nix` and update these values:

```nix
home.username = "your-user";
home.homeDirectory = "/home/your-user";
```

Your NixOS system configuration should use the same username:

```nix
users.users.your-user = {
  isNormalUser = true;
  description = "your-user";
  extraGroups = [ "networkmanager" "wheel" ];
};
```

Replace the example username and description with your own.

A mismatch between these values can cause Home Manager to apply the configuration to the wrong user.

---

# Installation

Clone Nix4P:

```bash
cd ~/.config
git clone https://github.com/ortoklas/Nix4P.git ~/.config/home-manager
```

Enter the configuration directory:

```bash
cd ~/.config/home-manager
```

Edit `home.nix` and change the username and home directory to match your system.

If you already have a Home Manager configuration in this location, back it up before proceeding.

Build and apply the configuration:

```bash
home-manager switch
```

After the build finishes, log out and start a **Hyprland** session.

---

# Reference NixOS Configuration

Nix4P is primarily a **Home Manager** configuration.

A reference NixOS `configuration.nix` is included in the `reference/` directory.

It shows an example of the system-level setup used alongside Nix4P. It is provided as a reference and starting point, and is **not required** to use Nix4P.

The example includes:

- SDDM display manager and HiDPI settings
- Plasma 6 and Hyprland
- AMD graphics configuration
- Audio, networking, printing, and system services
- System packages and ZSH

## Using the Reference

The reference file is an example, not a ready-to-use system configuration.

1. Review `reference/configuration.nix`.
2. Adapt the hostname, username, timezone, graphics driver, and packages to your system.
3. Copy or merge the relevant settings into `/etc/nixos/configuration.nix`.
4. Keep your own `hardware-configuration.nix` in `/etc/nixos/`.
5. Review the configuration before rebuilding NixOS.

The reference imports `./hardware-configuration.nix`, which should resolve to your local hardware configuration when used from `/etc/nixos/`.

**Important:** The example enables the AMDGPU driver. Change `services.xserver.videoDrivers` to match your graphics hardware and NixOS setup. The SDDM settings and package selections may also need adapting.

Do not overwrite your existing hardware configuration. Back up your current NixOS configuration before making changes.

Most desktop customization in Nix4P lives in Home Manager. The system configuration and Home Manager configuration are maintained separately.

---

# Repository Layout

```text
Nix4P/
├── assets/
│   ├── nixos.svg
│   └── screenshot.png
├── docs/
│   └── PROJECT.md
├── modules/
│   ├── bindings.lua
│   ├── clipboard.nix
│   ├── fastfetch.nix
│   ├── fonts.nix
│   ├── hyprland.lua
│   ├── hyprland.nix
│   ├── keybindings.nix
│   ├── kitty.nix
│   ├── packages.nix
│   ├── quickshell.nix
│   ├── swaync.nix
│   └── waypaper.nix
├── quickshell/
│   ├── panels/
│   ├── theme/
│   ├── widgets/
│   └── shell.qml
├── radio/
│   ├── radio.py
│   ├── radio-status.py
│   └── stations.txt
├── reference/
│   └── configuration.nix
├── scripts/
│   ├── network-menu.sh
│   ├── quickshell-reload.sh
│   ├── radio-next
│   ├── radio-prev
│   ├── radio-toggle
│   ├── update-theme.sh
│   ├── wallpaper-picker.sh
│   └── window-grid-toggle.sh
├── wallpapers/
├── home.nix
└── README.md
```

---

# Where Do I Edit Things?

Most customization happens inside the Home Manager configuration.

| I want to... | Edit this file |
|---|---|
| Install or remove packages | `modules/packages.nix` |
| Configure Hyprland | `modules/hyprland.lua` |
| Change keyboard shortcuts | `modules/bindings.lua` |
| Configure Kitty | `modules/kitty.nix` |
| Change fonts | `modules/fonts.nix` |
| Customize the top bar | `quickshell/panels/TopBar.qml` |
| Modify panels | `quickshell/panels/` |
| Modify widgets | `quickshell/widgets/` |
| Change colors and theme settings | `quickshell/theme/` |
| Edit the keyboard shortcut cheat sheet | `quickshell/panels/KeybindsPanel.qml` |
| Add wallpapers | `wallpapers/` |
| Modify helper scripts | `scripts/` |
| Configure radio stations | `radio/stations.txt` |
| Change Home Manager imports and settings | `home.nix` |
| View the example system configuration | `reference/configuration.nix` |

## A Note About Hyprland Lua

Nix4P uses the Lua configuration interface for Hyprland.

The main configuration files are:

- `modules/hyprland.lua`
- `modules/bindings.lua`

Home Manager integration is handled by:

- `modules/hyprland.nix`
- `modules/keybindings.nix`

Edit the source files in the repository rather than generated files under `~/.config/hypr/`.

---

# Applying Changes

After editing your configuration, apply the changes with:

```bash
home-manager switch
```

For Quickshell changes, use the included reload script:

```bash
~/.config/home-manager/scripts/quickshell-reload.sh
```

Review changes before applying updates, especially if you have made your own modifications.

---

# Updating Nix4P

Enter your Home Manager directory:

```bash
cd ~/.config/home-manager
```

Pull the latest changes:

```bash
git pull
```

Apply the updated configuration:

```bash
home-manager switch
```

---

# Troubleshooting

### Hyprland configuration changes are not showing

Try reloading Hyprland:

```bash
hyprctl reload
```

### Quickshell changes are not showing

Run the reload script:

```bash
~/.config/home-manager/scripts/quickshell-reload.sh
```

### Home Manager build fails

Check the error output carefully. A typo or incorrect package name in a Nix file can prevent the configuration from building.

---

# Keyboard Shortcuts

Nix4P includes a keyboard shortcut reference panel.

Review the available shortcuts in:

```text
quickshell/panels/KeybindsPanel.qml
```

The actual Hyprland bindings are configured in:

```text
modules/bindings.lua
```

---

# First Steps

Once Nix4P is installed:

1. Check your username in `home.nix`.
2. Review the keyboard shortcuts.
3. Customize your wallpaper.
4. Explore the Quickshell panels and widgets.
5. Adjust packages and settings to your liking.

---

# Philosophy

Nix4P is meant to be a starting point, not a finished desktop product.

Keep what you like, change what you don't, and make it your own.

---

# Acknowledgements

Thanks to the NixOS, Hyprland, Quickshell, and Home Manager communities for their excellent work and documentation.
