#!/bin/bash
# 4.4 System information report
# Usage: ./04_sysinfo.sh

PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
REPORT="$PROJECT/reports/sysinfo_$(date +%Y-%m-%d_%H-%M-%S).txt"

# section TITLE COMMAND...: print a title, then run the command
section() {
    echo "== $1 =="
    shift               # drop the title, so "$@" is now only the command
    "$@"
    echo
}

# The 5 programs that use the most memory (plus the header line)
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

if make_report > "$REPORT"; then
    cat "$REPORT"
    echo "Report saved to: $REPORT"
else
    echo "Error: could not write the report"
    exit 1
fi
