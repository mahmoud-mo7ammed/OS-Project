#!/bin/bash
# 4.1 Directory and file management
# Usage: ./01_files.sh

# Absolute path of the project folder (the parent of this script's folder)
PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
BASE="$PROJECT/test_area"

# make_dir DIR: create a directory only if it does not exist
make_dir() {
    if [ -d "$1" ]; then
        echo "Already exists: $1"
    elif mkdir "$1"; then
        echo "Created directory: $1"
    else
        echo "Error: could not create $1"
        exit 1
    fi
}

# make_file FILE TEXT: create a file only if it does not exist
make_file() {
    if [ -e "$1" ]; then
        echo "Already exists: $1"
    else
        echo "$2" > "$1"
        echo "Created file: $1"
    fi
}

# copy_file FROM TO: copy, but never overwrite
copy_file() {
    if [ -e "$2" ]; then
        echo "Already exists, not copied: $2"
    else
        cp "$1" "$2" && echo "Copied: $1 -> $2"
    fi
}

# move_file FROM TO: move or rename, but never overwrite
move_file() {
    if [ -e "$2" ]; then
        echo "Already exists, not moved: $2"
    else
        mv "$1" "$2" && echo "Moved: $1 -> $2"
    fi
}

echo "== 1. Create directories (absolute paths) =="
make_dir "$BASE"
for name in docs data archive; do
    make_dir "$BASE/$name"
done

echo
echo "== 2. Create sample files =="
make_file "$BASE/docs/notes.txt" "These are my notes"
make_file "$BASE/data/delete_me.txt" "This is only a test file"
# These two are moved or renamed below, so create them only the first time
[ -e "$BASE/archive/old.txt" ] || make_file "$BASE/data/old.txt" "An old file"
[ -e "$BASE/docs/tasks.txt" ] || make_file "$BASE/docs/todo.txt" "Finish the project"

echo
echo "== 3. Copy, move and rename (relative paths) =="
cd "$BASE" || exit 1
echo "Current directory: $(pwd)"
copy_file docs/notes.txt data/notes_copy.txt
move_file data/old.txt archive/old.txt
move_file docs/todo.txt docs/tasks.txt

echo
echo "== 4. Remove one test file =="
if [ -f data/delete_me.txt ]; then
    rm data/delete_me.txt && echo "Removed: data/delete_me.txt"
fi

echo
echo "== 5. Final structure =="
tree "$BASE"
