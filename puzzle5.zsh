#!/bin/zsh

updateInventory=$(osascript -e 'text returned of (display dialog "Would you like to perform an inventory update?" default answer "yes/no" buttons {"OK"} default button 1)')


if [[ "$updateInventory" == "yes" ]];then
	jamf recon
	osascript -e 'display dialog "Updating inventory is complete"'
else
	osascript -e 'display dialog "Inventory has not been updated."'
fi
