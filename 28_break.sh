#!/bin/bash

no=6

for i in 1 2 3 4 5 6 7 8 9 10
do
    #Break the loop if no is found
    if [[ $i -eq $no ]]
    then
        echo "$no is found"
        break
    fi
    echo "The number is $i"
done
