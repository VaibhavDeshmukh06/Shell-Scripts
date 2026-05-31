#!/bin/bash

read -p "Enter the file name: " file

if [ -z "$file" ]; then

	echo "Error! You did not enter the file name."

fi

if [ -f "$file" ]; then

	echo "The file $file exists."

else
	echo "The file does not exist."

fi
