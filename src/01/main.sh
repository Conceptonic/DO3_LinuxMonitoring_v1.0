#!/bin/bash

source validate.sh
source output.sh

check_param_count "$@"

param="$1"

print_result "$param"