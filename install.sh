#!/usr/bin/env bash
set -eu

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/config"
HOME_FILES_DIR="$SCRIPT_DIR/home"
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

link_entries() {
    source_dir="$1"
    destination_dir="$2"

    [ -d "$source_dir" ] || return 0
    mkdir -p "$destination_dir"

    for source in "$source_dir"/* "$source_dir"/.[!.]* "$source_dir"/..?*; do
        [ -e "$source" ] || [ -L "$source" ] || continue
        [ "${source##*/}" = ".gitkeep" ] && continue

        destination="$destination_dir/${source##*/}"

        if [ -L "$destination" ] && [ "$(readlink "$destination")" = "$source" ]; then
            printf 'Já configurado: %s\n' "$destination"
        elif [ -e "$destination" ] || [ -L "$destination" ]; then
            printf 'Ignorado (destino já existe): %s\n' "$destination" >&2
        else
            ln -s "$source" "$destination"
            printf 'Criado: %s -> %s\n' "$destination" "$source"
        fi
    done
}

link_entries "$CONFIG_DIR" "$XDG_CONFIG_HOME"
link_entries "$HOME_FILES_DIR" "$HOME"
