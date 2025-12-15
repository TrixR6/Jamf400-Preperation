#!/bin/zsh

guess=$(osascript -e 'text returned of (display dialog "Guess the secret word!" default answer "Guess here" buttons {"OK"} default button 1)')

until [[  "$guess" == "Lumos" ]]; do
	
	if [[ "$guess" != "Lumos" ]]; then
		guess=$(osascript -e 'text returned of (display dialog "Incorrect! Guess again." default answer "Guess here" buttons {"OK"} default button 1)')
	fi
done

osascript -e 'display dialog "Congratulations! You guessed the correct word: Lumos! "'


###### Jamf Solution ######
#secretWord=""
#until [[ "$secretWord" == "Lumos" ]];do
#	secretWord=$(osascript -e 'text returned of (display dialog "Guess the secret word" default answer "SECRET_WORD_HERE" buttons {"OK"} default button 1)')
#done
#osascript -e 'dispaly dialog "Secret word was guessed correctly!"'