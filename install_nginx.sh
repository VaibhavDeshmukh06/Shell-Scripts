#!/bin/bash

name=nginx

sudo apt-get update

echo "Installing package $name..."
echo "-------------------------------------------------"
sudo apt-get install $name -y

echo ""
echo "Starting the package $name"
sudo systemctl start $name

echo "-------------------------------------------------"
echo ""

echo "Enabling Package $name"

sudo systemctl enable nginx

echo "-------------------------------------------------"

echo "Package Status: "
sudo systemctl status $name
