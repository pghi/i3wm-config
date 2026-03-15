# i3wm-config

Configuration files for the [i3 window manager](https://i3wm.org/).

## What's Included

| File | Description |
|------|-------------|
| `config` | Main i3 config — keybindings, workspaces, window rules, theming |
| `i3status.conf` | Status bar config — disk, wifi, battery, CPU, memory, volume, clock |
| `install.sh` | Installer — symlinks configs into `~/.config/i3/` |

## Quick Start

```bash
git clone <this-repo> ~/i3wm-config
cd ~/i3wm-config
./install.sh        # symlinks config files (backs up existing ones)
# Then press $mod+Shift+r to reload i3
```

Use `./install.sh --copy` to copy files instead of symlinking.

## Key Bindings

`$mod` = Super (Windows) key. Vim-style `h/j/k/l` and arrow keys both work.

| Binding | Action |
|---------|--------|
| `$mod+Return` | Terminal |
| `$mod+d` | Application launcher (dmenu) |
| `$mod+Shift+q` | Kill window |
| `$mod+h/j/k/l` | Focus left/down/up/right |
| `$mod+Shift+h/j/k/l` | Move window |
| `$mod+b` / `$mod+v` | Split horizontal / vertical |
| `$mod+f` | Fullscreen |
| `$mod+s/w/e` | Stacking / tabbed / toggle split |
| `$mod+Shift+space` | Toggle floating |
| `$mod+r` | Resize mode |
| `$mod+1-0` | Switch workspace |
| `$mod+Shift+1-0` | Move to workspace |
| `$mod+Shift+x` | Lock screen |
| `$mod+Shift+c` | Reload config |
| `$mod+Shift+r` | Restart i3 |
| `$mod+Shift+e` | Exit i3 |
| `Print` | Screenshot |

## Theme

Uses a [Gruvbox](https://github.com/morhetz/gruvbox)-inspired dark color scheme for window borders and the status bar.

## Dependencies

- **i3wm** — window manager
- **i3status** — status bar
- **dmenu** — application launcher
- **i3lock** — screen locker
- **picom** — compositor (transparency, vsync)
- **dunst** — notification daemon
- **scrot** — screenshots
- **feh** — wallpaper (optional)
- **nm-applet** — NetworkManager tray icon (optional)

On Debian/Ubuntu:

```bash
sudo apt install i3 i3status dmenu i3lock picom dunst scrot feh network-manager-gnome
```

On Arch:

```bash
sudo pacman -S i3-wm i3status dmenu i3lock picom dunst scrot feh network-manager-applet
```

## Customization

Edit the variables at the top of `config` to change:
- `$mod` — modifier key (default: Super)
- `$terminal` — terminal emulator
- `$menu` — launcher command and colors
- Workspace names, colors, and autostart applications
