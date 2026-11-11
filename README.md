# Dotfiles

This is the Git repository root. The `hyprland/` directory contains the actual
configuration files; it is not a submodule or a nested Git repository.

## Install

```sh
./hyprland/install.sh
```

This links the Hyprland and Waybar configs into `~/.config`. See
[the Hyprland notes](hyprland/README.md) for details.

## Review and save changes

```sh
cd ~/dotfiles
git status
git diff
git diff --cached
```

The existing GitHub remote is named `main`; the local branch is `master`.
After committing, push with `git push main master`.
