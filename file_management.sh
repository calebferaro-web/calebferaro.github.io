#!/bin/bash
#====================================================
# Feature: File and Directory Management
# Project: Linux Command Manager
# By: Caleb Feraro
# Purpose: Manage files and directories.
#=====================================================

# Create a file
createFile() {
    echo "Enter the filename:"
    read -r file

    if [ -z "$file" ]; then
        echo "Error: Filename cannot be empty."
    elif [ -e "$file" ]; then
        echo "Error: File already exists."
    else
        vi -- "$file"

        if [ -f "$file" ]; then
            echo "File created successfully."
        fi
    fi
}

# Create a directory
createDirectory() {
    echo "Enter the directory name:"
    read -r directory

    if [ -z "$directory" ]; then
        echo "Error: Directory name cannot be empty."
    elif [ -e "$directory" ]; then
        echo "Error: Directory or file already exists."
    else
        if mkdir -- "$directory"; then
            echo "Directory created successfully."
        else
            echo "Error: Could not create directory."
        fi
    fi
}

# View files and directories
viewFiles() {
    ls -lhF
}

# Copy a file
copyFile() {
    echo "Enter the filename to copy:"
    read -r file

    if [ -f "$file" ]; then
        echo "Enter the destination:"
        read -r destination

        if cp -i -- "$file" "$destination"; then
            echo "Copy command completed."
        else
            echo "Error: Could not copy file."
        fi
    else
        echo "Error: File does not exist."
    fi
}

# Move or rename a file
moveFile() {
    echo "Enter the filename:"
    read -r file

    if [ -f "$file" ]; then
        echo "Enter the new name or destination:"
        read -r destination

        if mv -i -- "$file" "$destination"; then
            echo "Move command completed."
        else
            echo "Error: Could not move file."
        fi
    else
        echo "Error: File does not exist."
    fi
}

# Search for a file
searchFile() {
    echo "Enter the filename:"
    read -r file

    if [ -z "$file" ]; then
        echo "Error: Filename cannot be empty."
    else
        find . -type f -name "$file"
    fi
}

# View file contents
viewContents() {
    echo "Enter the filename:"
    read -r file

    if [ -f "$file" ]; then
        cat -- "$file"
    else
        echo "Error: File does not exist."
    fi
}

# View current directory
viewDirectory() {
    echo "Your current directory is:"
    pwd
}

