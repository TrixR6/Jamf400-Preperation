#!/bin/zsh

no1=$(osascript -e 'text returned of (display dialog "Please enter your first number " default answer "1-10" buttons {"Submit!"} default button 1)')
no2=$(osascript -e 'text returned of (display dialog "Please enter your second number " default answer "1-10" buttons {"Submit!"} default button 1)')
no3=$(osascript -e 'text returned of (display dialog "Please enter your third number " default answer "1-10" buttons {"Submit!"} default button 1)')

if [[ $no1 == $no2 ]] || [[ $no1 == $no3 ]] || [[ $no2 == $no3 ]]; then
	osascript -e 'display dialog "At least two numbers match!"'
else
	osascript -e 'display dialog "No numbers match"'
fi