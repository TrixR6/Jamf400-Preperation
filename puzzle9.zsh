#!/bin/zsh

guess=$(osascript -e 'text returned of (display dialog "Guess the secret number!" default answer "1-100" buttons {"Guess!"} default button 1)')

while [[ $guess -ne 42 ]]; do
	guess=$(osascript -e 'text returned of (display dialog "Incorrect! Guess again" default answer "1-100" buttons {"Guess!"} default button 1)')
done

osascript -e 'display dialog "Great guess!"'