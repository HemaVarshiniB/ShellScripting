#!/bin/bash

create_dir() {
	mkdir demo
}

if ! create_dir; then
	echo "The code is EXITed because the directory already exists."
	exit 1
fi

echo "Hello there"
