#!/bin/bash

cleaner_path="./cleaner.sh"
chmod +x "$cleaner_path"

echo "Конвертація шляхів для Windows..."

cleaner_win_path=$(cygpath -w "$cleaner_path")

cmd_exe_path="/c/Windows/System32/cmd.exe"

bash_exe_win_path=$(cygpath -w "/c/msys64/usr/bin/bash.exe")

echo "Запуск $cleaner_win_path у новому вікні..."

$cmd_exe_path /k "\"$bash_exe_win_path\" \"$cleaner_win_path\""