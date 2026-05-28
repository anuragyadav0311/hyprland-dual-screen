#!/bin/bash

# 1. Create the virtual display
echo "Creating headless virtual display..."
hyprctl output create headless

# Wait a brief moment for Hyprland to initialize the new output
sleep 0.5

# 2. Find the exact name of the newly created HEADLESS display
HEADLESS_NAME=$(hyprctl monitors | grep -o 'HEADLESS-[0-9]\+' | tail -n 1)

if [ -z "$HEADLESS_NAME" ]; then
    echo "Error: Failed to create or detect headless display."
    exit 1
fi

echo "Detected virtual monitor as: $HEADLESS_NAME"

# 3. Configure the layout (Positions it to the right of your main 1920x1080 screen)
# Adjust '1920x0' if you want it on the left or change '1.20' to match your preferred scale factor
hyprctl keyword monitor "$HEADLESS_NAME, 1920x1080@60, 1920x0, 1.20"

echo "Layout configured. Launching Weylus..."
echo "--> Remember to change 'Capture' to $HEADLESS_NAME in your laptop's browser settings!"

# 4. Start Weylus server
weylus