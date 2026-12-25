# `.config/`
my personal configuration files(also known as dotfiles) :3

it includes the following configs(which can be installed separately):
- `fastfetch`
- `foot`
- `neovim`
- `Hyprland`
- `colorshell`
- `zsh`

also, the `Hyprland` config implements an [XDG Autostart](https://wiki.archlinux.org/title/XDG_Autostart)-like
feature. it gets enabled automatically if the current session is not running under
[UWSM](https://wiki.archlinux.org/title/Universal_Wayland_Session_Manager).
you can manually disable this behavior by disabling the `autostart` field under the
`$XDG_CONFIG_HOME/hypr/autostart.lua` module.

## Neovim
this repo includes my neovim configuration. See [`nvim/`](./nvim)

## Installation
you can install these by running the `apply.sh` script. If you don't want or want to install a specific config,
you can choose to install them individually, it'll prompt you for every config.

manual installation is also an option, as always :p

## Icon Theme
i personally use the [MoreWaita](https://github.com/somepaulo/MoreWaita) icon theme,
it has a lot of symbolic icons, making the system look a lot more adwaita, get it? :33

## Apps
- [`kdeconnect`](https://kdeconnect.kde.org), desktop phone integration (notifications, calls, fs mount and more)
- [`zen-browser`](https://zen-browser.app), beautiful firefox-based web browser
- [`neovim`](https://neovim.io), text editor I use for... editing text files
- [`euphonica`](https://github.com/htkhiem/euphonica), the music player (it's pretty, and it uses mpd)
- [`dissent`](https://github.com/diamondburned/dissent), the best discord client
