#!/bin/bash

source validate.sh
source stats.sh
source top.sh

if [ $# -ne 1 ]; then
    echo "Error: need 1 parameter"
    exit 1
fi

validate_input "$1"
DIR="$1"

START=$(date +%s.%N)

print_folder_stats "$DIR"
print_file_stats "$DIR"
print_top_folders "$DIR"
print_top_files "$DIR"
print_top_exec "$DIR"

END=$(date +%s.%N)
TIME=$(awk "BEGIN {printf \"%.1f\", $END - $START}")

echo "Script execution time (in seconds) = $TIME"