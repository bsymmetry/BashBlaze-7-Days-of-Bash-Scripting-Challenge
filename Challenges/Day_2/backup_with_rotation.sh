#!/usr/bin/env bash

# Function to display usage
function display_usage() {
	echo "Usage: $0 /path/to/source_directory"
}

# Check if directory is valid
if [ $# -eq 0] || [ ! -d "$1" ]; then
	echo "Error: Please provide a valid directory path as a command-line argument."
	display_usage
	exit 1
fi

# directory path
source_dir="$1"

# Function to create backup
function create_backup() {
	local timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
	local backup_dir="${source_dir}/backup_${timestamp}"

	# Create the backup folder
	mkdir "$backup_dir"
	mv -b "$source_dir" "$backup_dir"
	echo "Backup created successfully"
}

# Function to perform the rotation
function rotate() {
	local backups=($(ls -t "${source_dir}/backup_"* 2>dev/null))
	
	# Check if more than three backups present
	if [ "${#backups[@]}" -gt 3]; then
		local backups_to_remove="${backups[@]:3}"
		rm -rf "${backups_to_remove[@]}"
	fi
}

create_backup
rotate
