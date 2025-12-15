#!/bin/zsh

phoneNo=1

while [ ${#phoneNo} -ne 8 ]; do
	phoneNo=$(osascript -e 'text returned of (display dialog "Enter your phone number" default answer "1-100" buttons {"Submit!"} default button 1)')
done

echo ${phoneNo}

#Command to update the phone number would be jamf recon -phone $phoneNo



### Jamf Solution ###
#length="0"
#until [[ "$length" == 8 ]];do
#	phoneNumber=$(osascript -e 'text returned of (display dialog "Enter your phone number" default answer "123-1234" buttons {"OK"} default button 1)')
#done
#jamf recon -phone $phoneNumber