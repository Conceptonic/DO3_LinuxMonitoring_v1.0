#!/bin/bash

print_folder_stats() {
    local DIR="$1"

    TOTAL_FOLDERS=$(find "$DIR" -type d 2>/dev/null | wc -l)
    echo "Total number of folders (including all nested ones) = $TOTAL_FOLDERS"
}

print_file_stats() {
    local DIR="$1"

    TOTAL_FILES=$(find "$DIR" -type f 2>/dev/null | wc -l)
    CONF=$(find "$DIR" -type f -name "*.conf" 2>/dev/null | wc -l)
    TEXT=$(find "$DIR" -type f -name "*.txt" 2>/dev/null | wc -l)
    EXEC=$(find "$DIR" -type f -executable 2>/dev/null | wc -l)
    LOG=$(find "$DIR" -type f -name "*.log" 2>/dev/null | wc -l)

    ARCHIVE=$(find "$DIR" -type f \( \
        -name "*.zip" -o -name "*.tar" -o -name "*.gz" -o -name "*.rar" -o -name "*.7z" \
    \) 2>/dev/null | wc -l)

    LINKS=$(find "$DIR" -type l 2>/dev/null | wc -l)

    echo "Total number of files = $TOTAL_FILES"
    echo "Number of:"
    echo "Configuration files (with the .conf extension) = $CONF"
    echo "Text files = $TEXT"
    echo "Executable files = $EXEC"
    echo "Log files (with the extension .log) = $LOG"
    echo "Archive files = $ARCHIVE"
    echo "Symbolic links = $LINKS"
}