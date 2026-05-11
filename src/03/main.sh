#!/bin/bash

if [ $# -ne 4 ]; then
    echo "Error: need 4 parameters"
    exit 1
fi

for p in "$@"; do
    if ! [[ "$p" =~ ^[1-6]$ ]]; then
        echo "Error: parameters must be 1-6"
        exit 1
    fi
done

if [ "$1" -eq "$2" ] || [ "$3" -eq "$4" ]; then
    echo "Error: same colors"
    exit 1
fi

source colors.sh
source system_info.sh

print() {
    echo -e "\e[$(get_bg $1);$(get_font $2)m$3 =\e[0m \e[$(get_bg $4);$(get_font $5)m $6 \e[0m"
}

print $1 $2 "HOSTNAME" $3 $4 "$HOSTNAME"
print $1 $2 "TIMEZONE" $3 $4 "$TIMEZONE"
print $1 $2 "USER" $3 $4 "$USER"
print $1 $2 "OS" $3 $4 "$OS"
print $1 $2 "DATE" $3 $4 "$DATE"
print $1 $2 "UPTIME" $3 $4 "$UPTIME"
print $1 $2 "UPTIME_SEC" $3 $4 "$UPTIME_SEC"
print $1 $2 "IP" $3 $4 "$IP"
print $1 $2 "MASK" $3 $4 "$MASK"
print $1 $2 "GATEWAY" $3 $4 "$GATEWAY"
print $1 $2 "RAM_TOTAL" $3 $4 "$RAM_TOTAL"
print $1 $2 "RAM_USED" $3 $4 "$RAM_USED"
print $1 $2 "RAM_FREE" $3 $4 "$RAM_FREE"
print $1 $2 "SPACE_ROOT" $3 $4 "$SPACE_ROOT"
print $1 $2 "SPACE_ROOT_USED" $3 $4 "$SPACE_ROOT_USED"
print $1 $2 "SPACE_ROOT_FREE" $3 $4 "$SPACE_ROOT_FREE"