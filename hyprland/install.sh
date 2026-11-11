#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}
configs=(hypr waybar)

# Check every destination before making changes; never overwrite existing configs.
for name in "${configs[@]}"; do
    source_path="$repo_dir/$name"
    target_path="$config_dir/$name"
    if [[ ! -d "$source_path" ]]; then
        printf 'Missing config directory: %s\n' "$source_path" >&2
        exit 1
    fi
    if [[ -e "$target_path" || -L "$target_path" ]]; then
        if [[ -L "$target_path" && "$(readlink -f -- "$target_path")" == "$source_path" ]]; then
            continue
        fi
        printf 'Move the existing config aside first: %s\n' "$target_path" >&2
        exit 1
    fi
done

mkdir -p -- "$config_dir"
for name in "${configs[@]}"; do
    target_path="$config_dir/$name"
    if [[ ! -L "$target_path" ]]; then
        ln -sT -- "$repo_dir/$name" "$target_path"
    fi
    printf '%s -> %s\n' "$target_path" "$repo_dir/$name"
done
