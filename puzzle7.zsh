#!/bin/zsh

count=$(ls -d /Applications/*.app | wc -l | tr -d " ")

echo "<result>$count</result>"

if [[ count -gt 50 ]]; then
	osascript -e 'display dialog "Please see IT"'
fi

#Above if statement used due to lack of access to a development or testing env. 
#Create a smart group using the extention attribute to value over 50
#Create a policy with interaction tab scoped to the smart group. 