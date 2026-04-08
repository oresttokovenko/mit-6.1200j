#!/bin/bash

# Path to the textbook
TEXTBOOK="materials/textbook/mcs.pdf"

if [ ! -f "$TEXTBOOK" ]; then
    echo "Error: $TEXTBOOK not found."
    exit 1
fi

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <start_page> [end_page]"
    exit 1
fi

START_PAGE=$1
END_PAGE=${2:-$1}

pdftotext -f "$START_PAGE" -l "$END_PAGE" "$TEXTBOOK" -
