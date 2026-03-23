#!/bin/bash
# ~/bash_libs/my_functions.sh
# Личная библиотека базовых функций.

calc_sum() {
    echo "$(( $1 + $2 ))"
}

file_count() {
    local dir="${1:-.}"

    if [[ ! -d "$dir" ]]; then
        echo "0"
        return 1
    fi

    find "$dir" -maxdepth 1 -type f | wc -l
}

today() {
    date +"%d-%m-%Y"
}
