#!/bin/bash

num = 0

while(( num < 5 ))
do
	echo "Hello"
	echo $num
	num=$((num+1))
done
