#!/bin/bash

echo "Stopping Weylus..."
killall weylus 2>/dev/null

echo "Cleaning up headless virtual displays..."
# Loop through and remove any active HEADLESS displays safely
for monitor in $(hyprctl monitors | grep -o 'HEADLESS-[0-9]\+'); do
    echo "Removing $monitor..."
    hyprctl output remove "$monitor"
done

echo "Dual monitor session closed successfully."