#!/bin/bash
# ~/bash_libs/loader.sh

LIB_DIR="$HOME/bash_libs"
CONFIG_FILE="$LIB_DIR/libs.conf"

load_lib() {
    local lib_name="$1"
    local lib_file="$LIB_DIR/$lib_name.sh"

    if [[ -z "$lib_name" ]]; then
        echo "Не указано имя библиотеки" >&2
        return 1
    fi

    if [[ -f "$lib_file" ]]; then
        # shellcheck disable=SC1090
        source "$lib_file"
        echo "Загружена библиотека: $lib_name" >&2
        return 0
    fi

    echo "Библиотека не найдена: $lib_name" >&2
    return 1
}

if [[ -f "$CONFIG_FILE" ]]; then
    while IFS= read -r lib || [[ -n "$lib" ]]; do
        [[ -z "$lib" || "$lib" =~ ^[[:space:]]*# ]] && continue
        load_lib "$lib"
    done < "$CONFIG_FILE"
fi
