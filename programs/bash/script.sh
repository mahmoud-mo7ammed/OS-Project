#!/bin/bash
# Bash is interpreted: bash script.sh
grades=(85 90 80)

total=0
for grade in "${grades[@]}"; do
    total=$((total + grade))
done

average=$((total / ${#grades[@]}))
echo "Bash"
echo "Sum: $total"
echo "Average: $average"

if [ "$average" -ge 50 ]; then
    echo "Result: Pass"
else
    echo "Result: Fail"
fi
