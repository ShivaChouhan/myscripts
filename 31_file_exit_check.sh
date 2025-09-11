filepath="/home/ubuntu1/myscripts/test.csv"
if [[ -f $filepath ]]
then
    echo "File exist"
else
    echo "File not exist"
fi
