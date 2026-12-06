#!/bin/bash
# Watches Cinnamon theme changes and swaps the Mouse Pointer to match
gsettings monitor org.cinnamon.desktop.interface gtk-theme | while read -r line; do
    if [[ "$line" == *"Vervet-Dark"* ]]; then
        gsettings set org.cinnamon.desktop.interface cursor-theme "Bibata-Modern-Classic"
    elif [[ "$line" == *"Vervet-Light"* ]]; then
        gsettings set org.cinnamon.desktop.interface cursor-theme "Bibata-Modern-Ice"
    fi
done
