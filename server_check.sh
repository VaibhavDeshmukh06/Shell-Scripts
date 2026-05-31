#!/bin/bash

name="nginx"

read -p "Do you want to check the status (y or n): " ans

if [ "$ans" = "y" ]; then

	sudo systemctl status $name

else
	echo "Exited.."

fi
