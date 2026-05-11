#!/bin/bash

source utils.sh

print_top_folders() {
    local DIR="$1"

    echo "TOP 5 folders of maximum size arranged in descending order (path and size):"

    i=1
    while read -r size path; do
        size_fmt=$(format_size "$size")
        echo "$i - $path, $size_fmt"
        ((i++))
    done < <(du -k "$DIR" 2>/dev/null | sort -nr | head -n 5)
}

print_top_files() {
    local DIR="$1"

    echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"

    i=1
    while read -r size path; do
        size_fmt=$(format_size "$size")
        ext=$(get_extension "$path")

        echo "$i - $path, $size_fmt, $ext"
        ((i++))
    done < <(find "$DIR" -type f -exec du -k {} + 2>/dev/null | sort -nr | head -n 10)
}

print_top_exec() {
    local DIR="$1"

    echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"

    i=1
    while read -r size path; do
        size_fmt=$(format_size "$size")

        hash=$(md5sum "$path" 2>/dev/null | awk '{print $1}')
        [ -z "$hash" ] && hash="n/a"

        echo "$i - $path, $size_fmt, $hash"
        ((i++))
    done < <(find "$DIR" -type f -executable -exec du -k {} + 2>/dev/null | sort -nr | head -n 10)
}