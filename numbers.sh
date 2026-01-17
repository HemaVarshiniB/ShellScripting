#!/bin/bash

read -p "Enter a number: " num

if(( num % 4 == 0 )); then
	echo "Given Number is divisible by 4"
elif(( num >= 100 )); then
	echo "Given number is greater than or equal to 100"
else
	echo "Number is not divisible by 4 and less than 100"
fi

