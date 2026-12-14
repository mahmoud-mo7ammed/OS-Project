#!/bin/bash

HERE="$(cd "$(dirname "$0")" && pwd)"
DATA="$HERE/../test_area/data"

show_menu() {
    echo
    echo "===== Linux Project Menu ====="
    echo "1) Create and manage files"
    echo "2) Search and process text"
    echo "3) Permissions and user information"
    echo "4) System information report"
    echo "5) Back up a directory"
    echo "6) Delete one test file"
    echo "0) Exit"
}

delete_file() {
    if [ ! -d "$DATA" ]; then
        echo "No test files yet. Run option 1 first."
        return 1
    fi
    echo "Files you can delete:"
    ls "$DATA"
    read -r -p "File name: " name
    if [ -z "$name" ] || [[ "$name" == */* ]]; then
        echo "Error: write only a file name, without /"
        return 1
    fi
    if [ ! -f "$DATA/$name" ]; then
        echo "Error: file not found: $name"
        return 1
    fi
    read -r -p "Delete $name? (yes/no): " answer
    if [ "$answer" = "yes" ]; then
        rm -- "${DATA:?}/${name:?}" && echo "Deleted: $name"
    else
        echo "Cancelled, nothing was deleted."
        return 2
    fi
}

run_option() {
    case "$1" in
        1) bash "$HERE/01_files.sh" ;;
        2) read -r -p "Word to search for: " word
           bash "$HERE/02_search.sh" "$word" ;;
        3) bash "$HERE/03_permissions.sh" ;;
        4) bash "$HERE/04_sysinfo.sh" ;;
        5) read -r -p "Directory to back up: " dir
           bash "$HERE/05_backup.sh" backup "$dir" ;;
        6) delete_file ;;
        0) echo "Goodbye, $(whoami). Thank you for using the menu"; exit 0 ;;
        *) echo "Invalid choice: $1 (use 0 to 6)"; return 1 ;;
    esac
}

if [ $# -gt 0 ]; then
    run_option "$1"
    exit $?
fi

while true; do
    show_menu
    read -r -p "Choose an option: " choice || exit 0
    run_option "$choice"
    case $? in
        0) echo "[OK] The task finished successfully" ;;
        2) echo "[CANCELLED] The task was cancelled" ;;
        *) echo "[FAILED] The task did not finish" ;;
    esac
done
