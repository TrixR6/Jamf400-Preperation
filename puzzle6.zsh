#!/bin/zsh

returnCode=$(/Library/Application\ Support/Jamf/bin/jamfHelper.app/Contents/MacOS/jamfHelper -windowType hud -description "Would you like to perform a jamf inventory update?" -button1 "Yes" -button2 "No")

if [[ $returnCode -eq 0 ]];then
	jamf recon
else
	if [[ ! -f /Library/LaunchDaemons/puzzle6.plist ]];then
		tee /Library/LaunchDaemons/puzzle6.plist << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple Computer//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
	<dict>
		<key>Label</key>
		<string>com.puzzle6.jamf</string>
		<key>ProgramArguments</key>
		<array>
			<string>/bin/zsh</string>
			<string>/Users/mstridgenprestwood/Documents/Jamf 400 Preperation/puzzle6.zsh</string>
		</array>
		<key>StartInterval</key>
		<integer>18000</integer>
	</dict>
</plist>
EOF
		chmod 644 /Library/LaunchDaemons/puzzle6.plist
		chown root:wheel /Library/LaunchDaemons/puzzle6.plist
		launchctl bootstrap system /Library/LaunchDaemons/puzzle6.plist
	fi
fi