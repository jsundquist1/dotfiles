#!/usr/bin/env bash
PROFILE_PATH="$HOME/dotfiles/terminal/MyProfile.terminal"
PROFILE_NAME="MyProfile"

open "$PROFILE_PATH"

sleep 1

osascript -e "
tell application \"Terminal\"
    set default settings to settings set \"$PROFILE_NAME\"
end tell"
