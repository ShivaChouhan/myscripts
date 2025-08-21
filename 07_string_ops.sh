#!/bin/bash

myVar="Hey Buddy, How are you?"

myVarLength=${#myVar}
echo "lenght of the myVar is $myVarLength"

echo "myVar Upper case is ------- ${myVar^^}"
echo "myVar Lower case is ------- ${myVar,,}"

#To replace a string
newVar=${myVar/Buddy/Shiva Friends}
echo "newVar is ------- $newVar"
echo "myVar is ------- $myVar"

#To slice a string
echo "After slice ------- ${newVar:4:12}"


