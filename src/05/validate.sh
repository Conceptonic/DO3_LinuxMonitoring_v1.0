#!/bin/bash

validate_input() {
    if [ $# -ne 1 ]; then
        echo "Error: need 1 parameter"
        exit 1
    fi

    local DIR="$1"

    if [[ "$DIR" != */ ]]; then
        echo "Error: path must end with /"
        exit 1
    fi

    if [ ! -d "$DIR" ]; then
        echo "Error: directory does not exist"
        exit 1
    fi
}