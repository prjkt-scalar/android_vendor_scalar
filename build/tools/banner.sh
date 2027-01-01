#!/bin/bash
# Prints a title and label/value pairs beside the logo

bold=$'\e[1m' dim=$'\e[2m' accent=$'\e[38;5;209m' reset=$'\e[0m'
[ -n "$NO_COLOR" ] && bold= dim= accent= reset=

lines=("" "$bold$1$reset" "")
shift
while [ $# -gt 1 ]; do
    printf -v line '%s%-9s%s%s' "$dim" "$1" "$reset" "$2"
    lines+=("$line")
    shift 2
done

i=0
while read -r row; do
    echo "  $accent$row$reset   ${lines[i++]}"
done < "${0%/*}/logo.txt"
echo
