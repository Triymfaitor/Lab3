#!/bin/bash

target_dir="${1:-.}"

echo "--- Скрипт Очищення ---"
echo "Цільова директорія: $target_dir"
echo ""

echo "Крок 1: Видалення порожніх файлів..."
find "$target_dir" -type f -empty -delete

echo "Крок 2: Видалення порожніх директорій..."
find "$target_dir" -type d -empty -delete
find "$target_dir" -type d -empty -delete

echo ""
echo "Очищення завершено."
echo "Це вікно не закриється автоматично."
echo "(Його тримає відкритим команда 'cmd /k')"