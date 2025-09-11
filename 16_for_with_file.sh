#!/bin/bash

# Getting values from a file neme.txt

FILE="/home/ubuntu1/myscripts/names.txt"

for name in $(cat $FILE)
do
    echo "Name is $name"
done