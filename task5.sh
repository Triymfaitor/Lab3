#!/bin/bash

n="${1:-5}"
output_file="top_output.txt"
temp_file="top_temp.txt"

echo "Запуск 'top' в пакетному режимі (1 ітерація)..."

top -b -n 1 > "$output_file"

echo "Вивід 'top' збережено в $output_file."
echo "Залишаємо перші $n рядків..."

head -n "$n" "$output_file" > "$temp_file"

mv "$temp_file" "$output_file"

echo "Файл $output_file успішно обрізано."
echo "--- Вміст файлу $output_file ---"
cat "$output_file"
echo "-----------------------------------"