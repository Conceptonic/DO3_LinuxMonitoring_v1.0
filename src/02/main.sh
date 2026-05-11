#!/bin/bash

source system_info.sh

output="HOSTNAME = $HOSTNAME
TIMEZONE = $TIMEZONE
USER = $USER
OS = $OS
DATE = $DATE
UPTIME = $UPTIME
UPTIME_SEC = $UPTIME_SEC
IP = $IP
MASK = $MASK
GATEWAY = $GATEWAY
RAM_TOTAL = $RAM_TOTAL
RAM_USED = $RAM_USED
RAM_FREE = $RAM_FREE
SPACE_ROOT = $SPACE_ROOT
SPACE_ROOT_USED = $SPACE_ROOT_USED
SPACE_ROOT_FREE = $SPACE_ROOT_FREE"

echo "$output"

read -p "Press Y to save file: " answer

if [[ "$answer" == "Y" || "$answer" == "y" ]]; then
    file=$(date "+%d_%m_%y_%H_%M_%S.status")
    echo "$output" > "$file"
    echo "Data saved to $file"ß
else
    echo "Data not saved"
fi