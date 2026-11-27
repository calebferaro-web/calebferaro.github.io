#!/bin/bash
#====================================================
# Feature 2: User Input
# Project: Linux Command Manager
# By: Preetinder
# Purpose: Get and validate the user's menu selection
#====================================================

while true
do
    echo
    echo "Please select an option from the menu (1-11):"
    read -r choice

    if [ -z "$choice" ]; then
        echo "Error: You did not enter a selection."
        echo "Please enter a number between 1 and 11."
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
            echo "You selected: Create a File"
            break
            ;;
        2)
            echo "You selected: Create a Directory"
            break
            ;;
        3)
            echo "You selected: View Files and Directories"
            break
            ;;
        4)
            echo "You selected: Copy a File"
            break
            ;;
        5)
            echo "You selected: Move or Rename a File"
            break
            ;;
        6)
            echo "You selected: Delete a File"
            break
            ;;
        7)
            echo "You selected: Search for a File"
            break
            ;;
        8)
            echo "You selected: View File Contents"
            break
            ;;
        9)
            echo "You selected: View Current Directory"
            break
            ;;
        10)
            echo "You selected: Recycle Bin"
            break
            ;;
        11)
            echo "You selected: Exit"
            echo "Thank you for using Linux Command Manager."
            break
            ;;
        *)
            echo "Error: Invalid menu option."
            echo "Please choose a number from 1 to 11."
            ;;
    esac
done
