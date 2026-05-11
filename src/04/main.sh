#!/bin/bash

if [ -f config.conf ]; then
    source config.conf
fi

source colors.sh
source system_info.sh

default_bg1=6
default_font1=1
default_bg2=2
default_font2=4

src_bg1="config"
src_font1="config"
src_bg2="config"
src_font2="config"

if [ $# -eq 4 ]; then
    column1_background=$1
    column1_font_color=$2
    column2_background=$3
    column2_font_color=$4

    src_bg1="param"
    src_font1="param"
    src_bg2="param"
    src_font2="param"

elif [ $# -ne 0 ]; then
    echo "Error: need 4 parameters or none"
    exit 1
fi

if [ -z "${column1_background+x}" ]; then
    column1_background=$default_bg1
    src_bg1="default"
fi

if [ -z "${column1_font_color+x}" ]; then
    column1_font_color=$default_font1
    src_font1="default"
fi

if [ -z "${column2_background+x}" ]; then
    column2_background=$default_bg2
    src_bg2="default"
fi

if [ -z "${column2_font_color+x}" ]; then
    column2_font_color=$default_font2
    src_font2="default"
fi

for p in $column1_background $column1_font_color $column2_background $column2_font_color; do
    if ! [[ "$p" =~ ^[1-6]$ ]]; then
        echo "Error: color must be 1-6"
        exit 1
    fi
done

if [ "$column1_background" -eq "$column1_font_color" ] || \
   [ "$column2_background" -eq "$column2_font_color" ]; then
    echo "Error: same colors"
    exit 1
fi

print() {
    echo -e "\e[$(get_bg "$1");$(get_font "$2")m$3 =\e[0m \e[$(get_bg "$4");$(get_font "$5")m $6 \e[0m"
}

print $column1_background $column1_font_color "HOSTNAME" $column2_background $column2_font_color "$HOSTNAME"
print $column1_background $column1_font_color "TIMEZONE" $column2_background $column2_font_color "$TIMEZONE"
print $column1_background $column1_font_color "USER" $column2_background $column2_font_color "$USER"
print $column1_background $column1_font_color "OS" $column2_background $column2_font_color "$OS"
print $column1_background $column1_font_color "DATE" $column2_background $column2_font_color "$DATE"
print $column1_background $column1_font_color "UPTIME" $column2_background $column2_font_color "$UPTIME"
print $column1_background $column1_font_color "UPTIME_SEC" $column2_background $column2_font_color "$UPTIME_SEC"
print $column1_background $column1_font_color "IP" $column2_background $column2_font_color "$IP"
print $column1_background $column1_font_color "MASK" $column2_background $column2_font_color "$MASK"
print $column1_background $column1_font_color "GATEWAY" $column2_background $column2_font_color "$GATEWAY"
print $column1_background $column1_font_color "RAM_TOTAL" $column2_background $column2_font_color "$RAM_TOTAL"
print $column1_background $column1_font_color "RAM_USED" $column2_background $column2_font_color "$RAM_USED"
print $column1_background $column1_font_color "RAM_FREE" $column2_background $column2_font_color "$RAM_FREE"
print $column1_background $column1_font_color "SPACE_ROOT" $column2_background $column2_font_color "$SPACE_ROOT"
print $column1_background $column1_font_color "SPACE_ROOT_USED" $column2_background $column2_font_color "$SPACE_ROOT_USED"
print $column1_background $column1_font_color "SPACE_ROOT_FREE" $column2_background $column2_font_color "$SPACE_ROOT_FREE"

echo

print_param() {
    local value=$1
    local source=$2

    if [ "$source" = "default" ]; then
        echo "default ($(get_name $value))"
    else
        echo "$value ($(get_name $value))"
    fi
}

echo -n "Column 1 background = "
print_param $column1_background $src_bg1

echo -n "Column 1 font color = "
print_param $column1_font_color $src_font1

echo -n "Column 2 background = "
print_param $column2_background $src_bg2

echo -n "Column 2 font color = "
print_param $column2_font_color $src_font2