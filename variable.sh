#!/bin/bash
#This is a single line comment


<<Text_comment_block
This 
is 
multi line comment
Text_comment_block

name="Joe"
echo "You entered $name and $(date)"

echo "Enter a name: "
read username
echo "You entered $username"

read -p "Enter username: " username
echo "You entered $username"

sudo useradd -m $username
echo "User added successfully"

