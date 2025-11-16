#!/bin/bash

sleep 1

DEVICE_NAME="DELL0A20:00 06CB:CE65 Touchpad"
PROP="libinput Tapping Enabled"

PROP_ID=$(xinput list-props "$DEVICE_NAME" | grep "$PROP" | cut -d'(' -f2 | cut -d')' -f1)

[ -n "$PROP_ID" ] && xinput set-prop "$DEVICE_NAME" "$PROP" 1
