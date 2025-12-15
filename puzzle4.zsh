#!/bin/zsh

returnCode=$(/Library/Application\ Support/Jamf/bin/jamfHelper.app/Contents/MacOS/jamfHelper -windowType hud -description "Click Yes to open the Jamf website." -button1 "Yes" -button2 "No")

if [[ $returnCode -eq 0 ]]; then
	open -a Safari https://www.jamf.com/
else
	/Library/Application\ Support/Jamf/bin/jamfHelper.app/Contents/MacOS/jamfHelper -windowType hud -description "Script finished" -button1 "Exit"
fi
