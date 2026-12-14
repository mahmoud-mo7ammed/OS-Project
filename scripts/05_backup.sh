#!/bin/bash

PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
BACKUPS="$PROJECT/backups"
STAMP="$(date +%Y-%m-%d_%H-%M-%S)"

usage() {
    echo "Usage: $0 backup DIRECTORY"
    echo "       $0 list ARCHIVE"
    echo "       $0 restore ARCHIVE FILE"
    exit 1
}

make_backup() {
    if [ ! -d "$1" ]; then
        echo "Error: source directory not found: $1"
        exit 1
    fi
    source="$(cd "$1" && pwd)"
    archive="$BACKUPS/$(basename "$source")_$STAMP.tar.gz"
    mkdir -p "$BACKUPS"
    if [ -e "$archive" ]; then
        echo "Error: backup already exists: $archive"
        exit 1
    fi
    if tar -czf "$archive" -C "$(dirname "$source")" "$(basename "$source")"; then
        echo "Success: backup saved to $archive"
    else
        echo "Error: backup failed"
        exit 1
    fi
}

list_backup() {
    if [ ! -f "$1" ]; then
        echo "Error: backup not found: $1"
        exit 1
    fi
    tar -tzf "$1"
}

restore_file() {
    if [ ! -f "$1" ]; then
        echo "Error: backup not found: $1"
        exit 1
    fi
    target="$PROJECT/restored/$STAMP"
    mkdir -p "$target"
    if tar -xzf "$1" -C "$target" "$2"; then
        echo "Success: restored to $target/$2"
    else
        echo "Error: could not restore $2"
        exit 1
    fi
}

case "$1" in
    backup)  [ $# -eq 2 ] || usage; make_backup "$2" ;;
    list)    [ $# -eq 2 ] || usage; list_backup "$2" ;;
    restore) [ $# -eq 3 ] || usage; restore_file "$2" "$3" ;;
    *)       usage ;;
esac
