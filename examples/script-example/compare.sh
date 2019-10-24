#!/bin/bash

name=$1

echo "Hello "$name","
echo "welcome back. We like to do some fun."

echo "Your submitted file has this path: "$2
echo "The content is: "

content=$(cat $2)
echo $content



if [ "$content" == "Hello, this is a textfile with content" ]
then
exit 0
else
echo "Content is wrong"
exit 1
fi



