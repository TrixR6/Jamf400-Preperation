#!/bin/zsh

if [[ -e /Users/Shared/file.txt ]]; then
	echo "File exists"
else
	touch /Users/Shared/file.txt
	echo "File Created"
fi
