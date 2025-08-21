#!/bin/bash

echo "enter your name"
read name
echo "Hello, $name! how are you today?"

#we can also provide a message in the read command 
read -p "what is your name " name
echo "Hello, $name! how are you today?"