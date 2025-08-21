#!/bin/bash

read -p "enter yaour marks:" marks

if [[ $marks -ge 80 ]]
then 
    echo "1st Divison"
elif [[ $marks -ge 60 ]]
then
    echo "2nd division"
elif [[ $marks -ge 40 ]]
then 
    echo "3rd division" 
else
    echo "you are fail"
fi