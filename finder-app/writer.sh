#!/bin/sh
# Writer script for assignment 1
# Author: Michael Kogan

if [ $# -lt 2 ]
then
	echo "arguments not specified"
	exit 1
fi
wrt_file=$1
wrt_str=$2

dir=$(dirname "$wrt_file")
mkdir -p "$dir"

if [ $? -ne 0 ]
then
	echo "can't create file $wrt_file"
	exit 1
fi

echo "$wrt_str" > "$wrt_file"

