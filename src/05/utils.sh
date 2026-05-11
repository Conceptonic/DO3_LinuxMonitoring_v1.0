#!/bin/bash

format_size() {
    local size=$1

    if (( size >= 1024*1024 )); then
        awk "BEGIN {printf \"%.2f GB\", $size/1024/1024}"
    elif (( size >= 1024 )); then
        awk "BEGIN {printf \"%.2f MB\", $size/1024}"
    else
        echo "${size} KB"
    fi
}

get_extension() {
    local path="$1"
    local ext="${path##*.}"

    if [[ "$path" != *.* ]] || [[ ${#ext} -gt 5 ]] || [[ "$ext" =~ ^[0-9]+$ ]]; then
        echo "no_extension"
    else
        echo "$ext"
    fi
}