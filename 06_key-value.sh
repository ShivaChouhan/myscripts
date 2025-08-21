#!/bin/bash

declare -A myArray

myArray=([name]=shiva [gender]=M [place]=indore)

echo "name is ${myArray[name]}"
echo "place is ${myArray[place]}" 
echo "${myArray[*]}"


