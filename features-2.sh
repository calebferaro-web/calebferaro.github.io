#!/bin/bash
#====================================================
# Feature 2: User Input
# Project: Linux Command Manager
# By: Preetinder
# Purpose: Execute main menu and validate user input
#====================================================

bash features-1.sh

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

viewFiles() {
    ls -lhF
}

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

searchFile() {
    echo "Enter the filename:"
    read -r file

    if [ -z "$file" ]; then
        echo "Error: Filename cannot be empty."
    else
        find . -type f -name "$file"
    fi
}

viewContents() {
    echo "Enter the filename:"
    read -r file

    if [ -f "$file" ]; then
        cat -- "$file"
    else
        echo "Error: File does not exist."
    fi
}

viewDirectory() {
    echo "Your current directory is:"
    pwd
}

mkdir -p ~/.recycle_bin

deleteFile() {
    echo "Enter filename to delete:"
    read -r file

    if [ -f "$file" ]; then
        mv -i -- "$file" ~/.recycle_bin/
    else
        echo "Error: File does not exist."
    fi
}

viewRecycleBin() {
    echo "Deleted files:"
    ls -A ~/.recycle_bin
}

restoreFile() {
    echo "Enter filename to restore:"
    read -r file

    if [ "$file" = "$(basename -- "$file")" ] &&
       [ -f ~/.recycle_bin/"$file" ]; then
        mv -i -- ~/.recycle_bin/"$file" .
    else
        echo "Error: File does not exist."
    fi
}

emptyRecycleBin() {
    echo "Permanently delete all files? (y/n)"
    read -r answer

    if [ "$answer" = "y" ]; then
        find ~/.recycle_bin -maxdepth 1 -mindepth 1 ! -type d -delete
        echo "Recycle Bin emptied."
    else
        echo "Deletion cancelled."
    fi
}

recycleBin() {
    while true
    do
        echo
        echo "===== Recycle Bin ====="
        echo "1. View Deleted Files"
        echo "2. Restore a File"
        echo "3. Empty Recycle Bin"
        echo "4. Return to Main Menu"

        echo "Enter your choice:"
        read -r binChoice || break

        case "$binChoice" in
            1) viewRecycleBin ;;
            2) restoreFile ;;
            3) emptyRecycleBin ;;
            4) break ;;
            *) echo "Error: Invalid option." ;;
        esac
    done
}

while true
do
    echo
    echo "Please select an option from the menu (1-11):"
    read -r choice || break

    if [ -z "$choice" ]; then
        echo "Error: You did not enter a selection."
        continue
    fi

    case "$choice" in
        *[!0-9]*)
            echo "Error: Invalid input. Please enter numbers only."
            continue
            ;;
    esac

    case "$choice" in
        1)
            createFile
            ;;
        2)
            createDirectory
            ;;
        3)
            viewFiles
            ;;
        4)
            copyFile
            ;;
        5)
            moveFile
            ;;
        6)
            deleteFile
            ;;
        7)
            searchFile
            ;;
        8)
            viewContents
            ;;
        9)
            viewDirectory
            ;;
        10)
            recycleBin
            ;;
        11)
            echo "Thank you for using Linux Command Manager."
            break
            ;;
        *)
            echo "Error: Invalid menu option."
            echo "Please choose a number from 1 to 11."
            ;;
    esac

    echo
    read -r -p "Press Enter to return to the main menu..."
    bash features-1.sh
done
