#!/bin/bash

filename="random_numbers.txt"

echo "Генерація 5 випадкових чисел..."

> "$filename"

for i in {1..5}; do
    echo $RANDOM >> "$filename"
done

echo "Згенеровані числа (вміст файлу $filename):"
cat "$filename"
echo "-----------------------------------"

smallest=$(sort -n "$filename" | head -n 1)

echo "Найменше число: $smallest"
echo "-----------------------------------"

echo "$smallest" > "$filename"

echo "Результат (новий вміст файлу $filename):"
cat "$filename"