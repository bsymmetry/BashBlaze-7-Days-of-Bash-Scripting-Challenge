#!/usr/bin/env bash

# Part 1: File and Directory Exploration

echo "Welcome to the Interactice File and Directory Explorer!"

ls -lh | awk '$1 == "total" {next}{printf "-%s (%s)\n", $9, $5}'


for ((;;)); do
	read -p "Enter a line of text (Press Enter without text to exit): " input

	if [[ -n "$input" ]]; then
		count=$(wc -m "$input")
		printf "Character Count: %d" "$count"
	else
		echo "Exiting the Interactive Explorer. Goodbye!"
		break
	fi
done
