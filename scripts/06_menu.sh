#!/bin/bash
# 4.6 Menu-driven script that combines the other scripts
# Usage: ./06_menu.sh            show the menu
#        ./06_menu.sh NUMBER     run one option and exit

HERE="$(cd "$(dirname "$0")" && pwd)"
DATA="$HERE/../test_area/data"        # files may be deleted only from here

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

# Ask for a file name and delete it safely
delete_file() {
    if [ ! -d "$DATA" ]; then
        echo "No test files yet. Run option 1 first."
        return 1
    fi
    echo "Files you can delete:"
    ls "$DATA"
    read -r -p "File name: " name
    # A name with / could point outside the test folder, so refuse it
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
        # :? stops the script if a variable is empty, so rm never gets "/"
        rm -- "${DATA:?}/${name:?}" && echo "Deleted: $name"
    else
        echo "Cancelled, nothing was deleted."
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

# With an argument: run that option once and return its exit status
if [ $# -gt 0 ]; then
    run_option "$1"
    exit $?
fi

# Without an argument: repeat the menu until the user chooses 0
while true; do
    show_menu
    read -r -p "Choose an option: " choice || exit 0
    if run_option "$choice"; then
        echo "[OK] The task finished successfully"
    else
        echo "[FAILED] The task did not finish"
    fi
done
