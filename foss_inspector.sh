#!/bin/bash
# ============================================================
# Script Name : foss_inspector.sh
# Purpose     : Check if chosen FOSS software is installed,
#               display its version, and describe its purpose
# Author      : [Your Name] | Course: Open Source Software
# Usage       : bash foss_inspector.sh
# ============================================================

# --- Define the software package to inspect ---
SOFTWARE_CHOICE="python3"

# --- Check if the package is installed using dpkg ---
if dpkg -l | grep -q "$SOFTWARE_CHOICE"; then

    # Package is found — retrieve version information
    VERSION=$(dpkg -l | grep "$SOFTWARE_CHOICE" | awk '{print $3}' | head -1)
    echo "--------------------------------------------"
    echo "  Package  : $SOFTWARE_CHOICE"
    echo "  Status   : INSTALLED"
    echo "  Version  : $VERSION"
    echo "--------------------------------------------"

    # --- Use a case statement to print a description ---
    case $SOFTWARE_CHOICE in
        python3)
            echo "  Purpose: General-purpose language used for"
            echo "  web dev, data science, and automation."
            ;;
        git)
            echo "  Purpose: Distributed version control system"
            echo "  for tracking code changes."
            ;;
        vim)
            echo "  Purpose: Powerful terminal-based text editor."
            ;;
        *)
            echo "  Purpose: No description available."
            ;;
    esac

else
    # Package is not found on this system
    echo "  [NOT FOUND] $SOFTWARE_CHOICE is not installed."
fi

echo "--------------------------------------------"
