#!/bin/bash

LOG_DIR="/var/log"
OUTPUT="critical_errors.txt"
echo "Searching for critical errors in $LOG_DIR..."
grep -Ei "error|fail" $LOG_DIR/everything.log 2>/dev/null > $OUTPUT
if [ -s "$OUTPUT" ]; then
    echo "Warning! Errors found. Check file $OUTPUT"
else
    echo "No errors found. The system is stable."
    rm $OUTPUT
fi 
