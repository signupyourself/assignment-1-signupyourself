if [ $# -eq 2 ]
then
    writefile=$1
    writestr=$2
    install -D /dev/null $writefile
    if [ $? -ne 0 ]
    then
        echo "File could not be created"
        exit 1
    else
        echo $writestr > $writefile
    fi
else 
    echo "Not all arguments provided"
    exit 1
fi
