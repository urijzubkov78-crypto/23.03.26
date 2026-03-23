#!/bin/bash
# ~/lab_report.sh

source "$HOME/bash_libs/loader.sh"

validate_args 1 "Использование: $0 <директория>" "$@" || exit 1

TARGET_DIR="$1"

if [[ ! -d "$TARGET_DIR" ]]; then
    print_red "Ошибка: директория не найдена: $TARGET_DIR" >&2
    exit 1
fi

subdir_count() {
    local dir="$1"
    find "$dir" -mindepth 1 -maxdepth 1 -type d | wc -l
}

print_header "Отчет для директории: $TARGET_DIR"
print_green "Количество файлов: $(file_count "$TARGET_DIR")"
print_yellow "Количество поддиректорий: $(subdir_count "$TARGET_DIR")"
print_blue "Размер директории: $(du -sh "$TARGET_DIR" 2>/dev/null | cut -f1)"
echo "Дата отчета: $(today)"
