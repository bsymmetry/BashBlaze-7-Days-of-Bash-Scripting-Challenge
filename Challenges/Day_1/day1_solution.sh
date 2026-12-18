#!/usr/bin/env bash

## Task 1: Comments

In bash scripts, comments are used to add explanatory notes or disable certain lines of code. Your task is to create a bash script with comments explaining what the script does.

## Task 2: Echo
echo "Hello, World!"

## Task 3: Variables

var1=1
var2=2

## Task 4: Using Variables

## Now that you have declared variables, let's use them to perform a simple task. Create a bash script that takes two variables (numbers) as input and prints their sum using those variables.
echo $((var1 + var2))

## Task 5: Using Built-in Variables

## Bash provides several built-in variables that hold useful information. Your task is to create a bash script that utilizes at least three different built-in variables to display relevant information.
echo $PWD
echo $USER
echo $PATH

## Task 6: Wildcards

## Wildcards are special characters used to perform pattern matching when working with files. Your task is to create a bash script that utilizes wildcards to list all the files with a specific extension in a directory.
ls -al *.md
