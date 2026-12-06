#!/bin/bash
PROFILE_NAME="Vervet"
PROFILE_SLUG=$(uuidgen)
DCONF_PATH="/org/gnome/terminal/legacy/profiles:"

EXISTING_PROFILES=$(dconf read $DCONF_PATH/list | tr -d "[]'")
if [ -z "$EXISTING_PROFILES" ]; then
    dconf write $DCONF_PATH/list "['$PROFILE_SLUG']"
else
    dconf write $DCONF_PATH/list "['${EXISTING_PROFILES//, /\', \'}', '$PROFILE_SLUG']"
fi

dconf write $DCONF_PATH/:$PROFILE_SLUG/visible-name "'$PROFILE_NAME'"
dconf write $DCONF_PATH/:$PROFILE_SLUG/use-theme-colors "true"
dconf write $DCONF_PATH/:$PROFILE_SLUG/bold-is-bright "false"
dconf write $DCONF_PATH/:$PROFILE_SLUG/palette "['#2E2B2A', '#D9383A', '#6B8E4E', '#A57F56', '#4CA3A8', '#B85D6F', '#5BC2C7', '#CFC9BA', '#4A4544', '#E85A5C', '#82A862', '#C29A6E', '#72D2D7', '#D17A8C', '#7CE0E5', '#E5E0D3']"
dconf write $DCONF_PATH/default "'$PROFILE_SLUG'"

echo "GNOME Terminal profile '$PROFILE_NAME' created with system-theme tracking!"
