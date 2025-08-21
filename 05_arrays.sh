#!/bin/bash

#Arrays

myArray=(2 20 30.5 hello "hi buddy!")

echo "all array value ${myArray[*]}"

echo "values at 2nd index ${myArray[2]}"

echo "Array length ${#myArray[*]}"

echo "display value from 2 to 3 index ${myArray[*]:2:2}"

echo "display value from 2nd index ${myArray[*]:2}"

<<com 
updating new values in array
com

myArray+=(new 30 40)

echo "updated array is ${myArray[*]}"
