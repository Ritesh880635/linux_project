#!/bin/bash
# ============================================================
# Script Name : manifesto_generator.sh
# Purpose     : Interactively generate a personalised
#               open source philosophy statement
# Author      : [Your Name] | Course: Open Source Software
# Usage       : bash manifesto_generator.sh
# Note        : Demonstrates alias concept via comment below
# ============================================================

# --- alias concept (demonstration via comment) ---
# alias manifesto='bash manifesto_generator.sh'
# Running 'manifesto' would execute this script directly

# --- Get the current date for the output file ---
DATE=$(date "+%Y-%m-%d")
OUTPUT_FILE="manifesto_$DATE.txt"

echo "============================================"
echo "    OPEN SOURCE MANIFESTO GENERATOR        "
echo "============================================"

# --- Ask the user three interactive questions ---
echo ""
read -p "  1. What is your name? " USER_NAME
read -p "  2. What open-source software do you use most? " SOFT
read -p "  3. In one word, what does open source mean to you? " WORD

# --- Compose the personalised manifesto paragraph ---
MANIFESTO="My name is $USER_NAME. I believe open source is about $WORD. "
MANIFESTO+="The software I rely on most is $SOFT, which represents "
MANIFESTO+="the power of shared knowledge and community collaboration. "
MANIFESTO+="Open source is not just code — it is a philosophy that "
MANIFESTO+="knowledge grows stronger when it is freely given."

# --- Write the manifesto to a .txt output file ---
echo "Generated on: $DATE" > "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "$MANIFESTO" >> "$OUTPUT_FILE"

# --- Confirm output to the user ---
echo ""
echo "--------------------------------------------"
echo "  Manifesto saved to: $OUTPUT_FILE"
echo "--------------------------------------------"
echo ""
echo "$MANIFESTO"
