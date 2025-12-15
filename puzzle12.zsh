#!/bin/zsh

i=0
guess=0


while [[ $guess -ne 42  ]]; do
	guess=$(osascript -e 'text returned of (display dialog "Please enter your guess " default answer "1-100" buttons {"Submit!"} default button 1)')
	(( i++ ))
done

if [[ $i -le 5 ]]; then
	osascript -e 'display dialog "GREAT GUESS!!! You got it!"'
else
	osascript -e 'display dialog "You got it!"'
fi

echo "You took $i times to guess the secret number."