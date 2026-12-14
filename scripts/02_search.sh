#!/bin/bash

PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
DIR="$PROJECT/test_area/search"
REPORT="$PROJECT/reports/search_report.txt"
WORD="${1:-error}"

mkdir -p "$DIR" "$PROJECT/reports" || exit 1

if [ ! -f "$DIR/app.log" ]; then
    cat > "$DIR/app.log" <<'DATA'
info: program started
error: file not found
info: user logged in
warning: disk almost full
error: file not found
info: user logged out
error: no connection
info: program stopped
DATA
fi
if [ ! -f "$DIR/fruits.txt" ]; then
    printf "apple\nbanana\napple\norange\nbanana\napple\n" > "$DIR/fruits.txt"
fi

make_report() {
    echo "== 1. find: all .txt files =="
    find "$DIR" -type f -name "*.txt"
    echo "Number of .txt files: $(find "$DIR" -type f -name "*.txt" | wc -l)"

    echo
    echo "== 2. grep: lines containing '$WORD' =="
    if grep -n -i -- "$WORD" "$DIR/app.log"; then
        echo "Number of matching lines: $(grep -c -i -- "$WORD" "$DIR/app.log")"
    else
        echo "No lines contain '$WORD'"
    fi

    echo
    echo "== 3. head: first 3 lines of app.log =="
    head -n 3 "$DIR/app.log"

    echo
    echo "== 4. tail: last 2 lines of app.log =="
    tail -n 2 "$DIR/app.log"

    echo
    echo "== 5. sort | uniq -c: how many times each fruit appears =="
    sort "$DIR/fruits.txt" | uniq -c | sort -rn

    echo
    echo "== 6. wc: lines, words and bytes =="
    wc "$DIR/app.log"
}

make_report | tee "$REPORT"
if [ "${PIPESTATUS[1]}" -ne 0 ]; then
    echo "Error: could not save the report"
    exit 1
fi
echo
echo "Report saved to: $REPORT"
