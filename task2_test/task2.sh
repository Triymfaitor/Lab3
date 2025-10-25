#!/bin/bash

script_name=$(basename "$0")

echo "Обробка вмісту поточної директорії..."

for item in *; do
    
    if [ "$item" == "$script_name" ]; then
        continue
    fi

    if [ -d "$item" ]; then
        echo " -> '$item' є директорією."
    
    elif [ -f "$item" ]; then
        new_dir="${item}_dir"
        
        mkdir "$new_dir"
        
        mv "$item" "$new_dir/"
        
        echo " -> Файл '$item' переміщено в '$new_dir'."
    fi
done

echo "Обробку завершено."