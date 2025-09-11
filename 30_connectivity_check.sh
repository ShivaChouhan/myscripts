read -p "which site you want to check: " site

ping -c 1 $site &> /dev/null

if [[ $? -eq 0 ]]
then
    echo "Succesfully connected to $site"
else
    echo "Unable to connect ot $site"
fi