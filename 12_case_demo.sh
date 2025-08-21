#!/bin/bash
echo "Provide an option"
echo "a for print date"
echo "b for list of script"
echo "c to check current location"

read choice

case $choice in
    a)
        echo "current date is: $(date)"
        ;;
    b)
        echo "list of script is $(ls)"
        ;;
    c)
        echo "current directory is $(pwd)"
        ;;
    *)echo "please provide a valid value";;
esac 