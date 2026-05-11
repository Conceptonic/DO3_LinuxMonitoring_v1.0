#!/bin/bash

check_param_count() {
    if [ $# -ne 1 ]; then
        echo "Error: need 1 parameter"
        exit 1
    fi
}

is_number() {
    local param="$1"
    [[ "$param" =~ ^[0-9]+$ ]]
}