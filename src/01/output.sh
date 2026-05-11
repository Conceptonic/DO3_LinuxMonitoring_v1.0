#!/bin/bash

print_result() {
    local param="$1"

    if is_number "$param"; then
        echo "Incorrect input"
    else
        echo "$param"
    fi
}