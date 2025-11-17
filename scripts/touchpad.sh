#!/bin/bash

sleep 1

DEVICE_ID=$(xinput list | grep -i "touchpad" | grep -iv "default" | awk '{print $6}' | cut -d'=' -f2)
PROP_ID=$(xinput list-props 10  | grep -i "libinput tapping enabled" | grep -iv "default" | cut -d'(' -f2 | cut -d')' -f1)

[ -n "$PROP_ID" ] && xinput set-prop "$DEVICE_ID" "$PROP_ID" 1
