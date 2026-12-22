#!/usr/bin/env bash

function create_user() {
	read "Please enter new username: " user
	read "Please enter new password: " passwd
	
	if [[ -n $(getent passwd "$user") ]]; then
		echo "Username is already in use"
		return -1
	fi

	user_added=$(sudo useradd -m "$user" -p "$passwd")
	
	if [[ -e user_added 1 ]]; then
		printf "User %s added successfully", user
	else
		echo "Error: user was not added"
	fi

	return 0
}


