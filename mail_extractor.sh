#!/bin/bash

# -------------------------------------------------------------
#  Mail Extractor Script (with Optional Domain Filtering)
# -------------------------------------------------------------
#  This script extracts email addresses from a given text file
#  and saves them into a separate output file. Optionally, it
#  can filter emails based on a specific domain.
#
#  Usage:
#     ./mail_extractor.sh input.txt output.txt [-d domain.com]
#
#  Help:
#     ./mail_extractor.sh -h
# -------------------------------------------------------------

show_help() {
    echo "----------------------------------------------"
    echo "               MAIL EXTRACTOR - HELP"
    echo "----------------------------------------------"
    echo "This script extracts email addresses from a text"
    echo "file and writes them into another file."
    echo
    echo "Usage:"
    echo "   $0 <input_file> <output_file> [-d domain.com]"
    echo
    echo "Examples:"
    echo "   $0 records.txt emails.txt"
    echo "   $0 records.txt gmail_only.txt -d gmail.com"
    echo
    echo "Parameters:"
    echo "   input_file      : The text file to scan"
    echo "   output_file     : The file where extracted"
    echo "                     email addresses will be stored"
    echo
    echo "Optional Flags:"
    echo "   -d <domain>     : Extract only emails from this"
    echo "                     domain (e.g., gmail.com)"
    echo "   -h | --help     : Show this help menu"
    echo "----------------------------------------------"
}

# Check for help request
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi

# Require at least 2 parameters
if [[ $# -lt 2 ]]; then
    echo "[!] Invalid usage. See help: $0 -h"
    exit 1
fi

INPUT_FILE="$1"
OUTPUT_FILE="$2"

DOMAIN_FILTER=""  # Optional

# Handle the optional -d parameter
if [[ "$3" == "-d" && -n "$4" ]]; then
    DOMAIN_FILTER="$4"
fi

# Check input file existence
if [[ ! -f "$INPUT_FILE" ]]; then
    echo "[!] Error: '$INPUT_FILE' not found."
    exit 1
fi

echo "[*] Extracting email addresses from '${INPUT_FILE}'..."

# Standard email regex
EMAIL_REGEX='[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'

# Apply domain filter if provided
if [[ -n "$DOMAIN_FILTER" ]]; then
    echo "[*] Applying domain filter: $DOMAIN_FILTER"
    grep -Eoi "$EMAIL_REGEX" "$INPUT_FILE" \
        | grep -Ei "@${DOMAIN_FILTER}$" \
        | sort -u > "$OUTPUT_FILE"
else
    grep -Eoi "$EMAIL_REGEX" "$INPUT_FILE" \
        | sort -u > "$OUTPUT_FILE"
fi

echo "[+] Extraction completed!"
echo "[+] Email list written to: $OUTPUT_FILE"
echo "[+] Number of emails found: $(wc -l < "$OUTPUT_FILE")"
