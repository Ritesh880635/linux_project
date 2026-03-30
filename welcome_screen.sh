#!/bin/bash
# ============================================================
# Script Name : welcome_screen.sh
# Purpose     : Display a welcome screen with system details
# Author      : [Your Name] | Course: Open Source Software
# Usage       : bash welcome_screen.sh
# ============================================================

# --- Collect system information using command substitution ---
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
DATE_TIME=$(date "+%A, %d %B %Y  %H:%M:%S")

# --- Display the welcome banner ---
echo "============================================"
echo "       WELCOME TO YOUR LINUX SYSTEM        "
echo "============================================"

# --- Display distribution and kernel information ---
echo ""
echo "  OS          : $DISTRO"
echo "  Kernel      : $KERNEL"

# --- Display current user and their home directory ---
echo ""
echo "  User        : $USER_NAME"
echo "  Home Dir    : $HOME_DIR"

# --- Display system uptime and current date/time ---
echo ""
echo "  Uptime      : $UPTIME"
echo "  Date & Time : $DATE_TIME"

# --- Display open-source license information ---
echo ""
echo "--------------------------------------------"
echo "  License Notice:"
echo "  This OS is distributed under the GNU"
echo "  General Public License (GPL) v2."
echo "  Free to use, modify, and share."
echo "--------------------------------------------"
echo ""
