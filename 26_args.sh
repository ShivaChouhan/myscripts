#!/bin/bash

set -x

if [[ $# -eq 0 ]]
then
    echo "Please provide atleast one argument"
    exit 1
fi

echo "First arg is $1"
echo "Second arg is $2"

echo "All the arguments are - $@"
echo "Number of arguments are - $#"

#For loop to access the values from argument

for value in $@
do
    echo "Arguments are $value"
done