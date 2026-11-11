# Hyprland dotfiles

Personal Hyprland desktop configuration within the Git repository at
`~/dotfiles`. This directory is an ordinary folder, not a separate repository
or a submodule.

## Contents

- `hypr/`: Hyprland Lua config, Hypridle, Hyprlock, Hyprpaper, wallpaper picker,
  and the existing wallpaper assets.
- `waybar/`: bar configuration, styling, and cursor workaround notes.
- `install.sh`: links both directories into `${XDG_CONFIG_HOME:-$HOME/.config}`.

The configuration lives at `~/dotfiles/hyprland`. The normal application paths
`~/.config/hypr` and `~/.config/waybar` are symlinks to these directories, so edits
through either path change the files in the dotfiles repository.

## Set up the links

```sh
./install.sh
```

The script can be rerun and refuses to replace an existing unrelated config.
To link into another directory, use `XDG_CONFIG_HOME=/path/to/config ./install.sh`.

## Manage changes

```sh
cd ~/dotfiles
git status
git diff
```

`hypr/hyprland.lua` is the active Hyprland configuration. The old
`hypr/hyprland.conf` remains as a legacy reference. Local backups are preserved
on disk and ignored by Git.

The wallpaper picker uses `~/Pictures/wallpapers`; the current wallpaper config
contains an absolute path there. That external image collection is not part of
this repository. Monitor names and brightness device settings are specific to
the current laptop.
