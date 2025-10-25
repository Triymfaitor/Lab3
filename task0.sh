#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Помилка: Скрипт вимагає рівно два числові параметри."
    echo "Приклад: ./task0.sh 10 5"
    exit 1
fi

script_name="$0"
param1=$1
param2=$2

if ! [[ "$param1" =~ ^[0-9]+$ ]] || ! [[ "$param2" =~ ^[0-9]+$ ]]; then
    echo "Помилка: Обидва параметри повинні бути числами."
    exit 1
fi

if [ $param1 -gt $param2 ]; then
    echo "Параметр 1 ($param1) більший за параметр 2 ($param2)."
    echo ""
    echo "--- Список псевдонімів (alias) ---"
    alias
else
    echo "Параметр 1 ($param1) не більший (менший або рівний) за параметр 2 ($param2)."
    echo ""
    
    script_size=$(wc -c < "$script_name")
    
    echo "Розмір файлу скрипта ($script_name): $script_size байт."
fi