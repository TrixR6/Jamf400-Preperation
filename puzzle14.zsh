#!/bin/zsh


i=0
initial=$(osascript -e 'text returned of (display dialog "Please enter initial one digit number!" default answer "0-9" buttons {"Submit!"} default button 1)')
initialr=$((initial%10))
num=0
c=0

until [[ i -eq 10 ]]; do
	num=$(osascript -e 'text returned of (display dialog "Please enter your double digit number!" default answer "10-99" buttons {"Submit!"} default button 1)')
	numr=$((num%10))
	if [[ $initialr -eq numr ]]; then
		(( c++ ))
	fi
	(( i++ ))
done

echo "You entered your initial number as the right most digit $c times!"