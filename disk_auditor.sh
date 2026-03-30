#!/bin/bash
# ============================================================
# Script Name : disk_auditor.sh
# Purpose     : Loop through key directories and report
#               disk usage, ownership, and permissions
# Author      : [Your Name] | Course: Open Source Software
# Usage       : bash disk_auditor.sh
# ============================================================

# --- Define the list of directories to audit ---
DIRS=("/etc" "/var" "/usr" "/home" "/tmp")

echo "============================================"
echo "       DISK AND PERMISSION AUDIT           "
echo "============================================"
echo ""

# --- Loop through each directory in the list ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory exists before auditing
    if [ -d "$DIR" ]; then

        # Extract disk usage using du and awk
        USAGE=$(du -sh "$DIR" 2>/dev/null | awk '{print $1}')

        # Extract owner and permissions using ls -ld and awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')

        # Display the results for this directory
        echo "  Directory : $DIR"
        echo "  Size      : $USAGE"
        echo "  Owner     : $OWNER"
        echo "  Perms     : $PERMS"
        echo "--------------------------------------------"

    else
        # Directory does not exist — skip it
        echo "  [SKIP] $DIR does not exist."
    fi

done
