#!/bin/bash

PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
REPORT="$PROJECT/reports/sysinfo_$(date +%Y-%m-%d_%H-%M-%S).txt"

FAILED=0

section() {
    echo "== $1 =="
    shift
    if ! "$@"; then
        echo "Error: this command failed: $1"
        FAILED=1
    fi
    echo
}

top_processes() {
    ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -n 6
}

make_report() {
    section "whoami: current user" whoami
    section "date: current date and time" date
    section "uptime -p: time since last boot" uptime -p
    section "hostname: name of this computer" hostname
    section "pwd: current directory" pwd
    section "uname -sr: system and kernel version" uname -sr
    section "df -h: used and free disk space" df -h /
    section "free -h: used and free memory" free -h
    section "ps: programs using the most memory" top_processes
}

mkdir -p "$PROJECT/reports" || exit 1

if ! make_report > "$REPORT"; then
    echo "Error: could not write the report"
    exit 1
fi

cat "$REPORT"
echo "Report saved to: $REPORT"

if [ "$FAILED" -ne 0 ]; then
    echo "Warning: at least one command failed"
    exit 1
fi
