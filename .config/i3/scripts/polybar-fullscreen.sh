#!/usr/bin/env bash

i3-msg -t subscribe -m '["window"]' |
jq --unbuffered -r '
    select(.change == "fullscreen_mode") |
    .container.fullscreen_mode
' |
while read -r mode; do
    if [ "$mode" -eq 1 ]; then
        polybar-msg cmd hide
    else
        polybar-msg cmd show
    fi
done
