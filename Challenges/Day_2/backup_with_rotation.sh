#!/usr/bin/env bash

shopt -s nullglob

while true; do
	files={ "$1"/backup* }
	count=${#files[@]}

	if (( count <= 3 )); then
		datetime=$(date '+%Y-%m-%d_%H-%M-%S')
		mkdir "$1"/backup_"$datetime"
	elif (( count > 3 ));
	# how do I find the oldest directory?	
		
		break
	fi

done
