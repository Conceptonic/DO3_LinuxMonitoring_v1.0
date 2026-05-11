#!/bin/bash

bg_colors=(47 41 42 44 45 40)
font_colors=(37 31 32 34 35 30)

names=("white" "red" "green" "blue" "purple" "black")

get_bg() {
    echo ${bg_colors[$1-1]}
}

get_font() {
    echo ${font_colors[$1-1]}
}

get_name() {
    echo ${names[$1-1]}
}