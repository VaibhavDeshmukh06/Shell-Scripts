#!/bin/bash

read -p "Enter the number: " num

if [ "$num" -lt 0 ]; then
	echo "Number $num is negative."

elif [ "$num" -gt 0 ]; then

	echo "Number $num is possitive."

elif [ "$num" -eq 0 ]; then
	echo "Number is 0."

else
	echo "Please enter valid integer."
	
fi
