#!/bin/sh
# Finder script for assignment 1
# Author: Michael Kogan

if [ $# -lt 2 ]
then
	echo "parameters missing"
	exit 1
else
	if [ ! -d "$1" ]
	then
		echo "not a directory"
		exit 1
	fi
fi
srch_dir=$1
srch_str=$2

Y=$(grep -r "$srch_str" "$srch_dir" | wc -l)
X=$(find "$srch_dir" -type f | wc -l)

echo "The number of files are ${X} and the number of matching lines are ${Y}"

