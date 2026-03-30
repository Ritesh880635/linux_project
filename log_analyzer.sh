#!/bin/bash
# ============================================================
# Script Name : log_analyzer.sh
# Purpose     : Read a log file, count lines matching a
#               keyword, and print a summary report
# Author      : [Your Name] | Course: Open Source Software
# Usage       : bash log_analyzer.sh <logfile> <keyword>
# Example     : bash log_analyzer.sh /var/log/syslog ERROR
# ============================================================

# --- Accept command-line arguments ---
LOG_FILE=$1    # First argument: path to the log file
KEYWORD=$2     # Second argument: keyword to search for
COUNT=0        # Initialise counter variable to zero

# --- Validate that the log file exists ---
if [ ! -f "$LOG_FILE" ]; then
    echo "  [ERROR] File not found: $LOG_FILE"
    exit 1
fi

echo "--------------------------------------------"
echo "  Log File : $LOG_FILE"
echo "  Keyword  : $KEYWORD"
echo "--------------------------------------------"

# --- Read the file line by line using a while loop ---
while IFS= read -r LINE; do

    # Check if the current line contains the keyword
    if echo "$LINE" | grep -q "$KEYWORD"; then
        # Increment counter each time keyword is found
        COUNT=$((COUNT + 1))
    fi

done < "$LOG_FILE"

# --- Print the final summary ---
echo "  Lines matching '$KEYWORD': $COUNT"
echo "--------------------------------------------"
