#!/usr/bin/env bash

# Part 1: File and Directory Exploration

echo "Welcome to the Interactice File and Directory Explorer!"

for (
ls


for (;;); do
	echo "Enter a line of text (Press Enter without text to exit): "

	if [[ -ne $1 ]]; then
		printf "Character Count: %d" (wc $1)
	else
		echo "Exiting the Interactive Explorer. Goodbye!"
		break
	fi
done
