#!/bin/bash

read -p "Input your age : " age
read -p "Input the country : " country

if [[ $age -gt 18 ]] && [[ $country == "india" ]]
then
    echo "You can vote"
else
    echo "You can't vote "
fi

