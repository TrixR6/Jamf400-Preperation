#!/bin/zsh

i=0
number=0
c=0

until [[ i -eq 10 ]]; do
	number=$(osascript -e 'text returned of (display dialog "Please enter your number!" default answer "1-100" buttons {"Submit!"} default button 1)')
	if [[ $number -eq 3 ]]; then
		(( c++ ))
	fi
	(( i++ ))
done

echo "You entered the number 3 $c times!"
