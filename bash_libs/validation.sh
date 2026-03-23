#!/bin/bash
# ~/bash_libs/validation.sh

is_number() {
    [[ "$1" =~ ^-?[0-9]+([.][0-9]+)?$ ]]
}

is_email() {
    [[ "$1" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]
}

is_dir_empty() {
    local dir_path="$1"
    local entries

    if [[ ! -d "$dir_path" ]]; then
        return 1
    fi

    shopt -s nullglob dotglob
    entries=("$dir_path"/*)
    shopt -u nullglob dotglob

    [[ ${#entries[@]} -eq 0 ]]
}

validate_args() {
    local expected_count="$1"
    local message="$2"
    shift 2

    if [[ $# -eq "$expected_count" ]]; then
        return 0
    fi

    echo "$message" >&2
    return 1
}
