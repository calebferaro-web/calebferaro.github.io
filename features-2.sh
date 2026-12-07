#!/bin/bash
#====================================================
# Feature 2: User Input
# Project: Linux Command Manager
# By: Preetinder
# Purpose: Execute main menu and validate user input
#====================================================

mainMenu() {
    clear

    rows=$(tput lines)
    cols=$(tput cols)

    start_row=$(( (rows - 21) / 2 ))
    start_col=$(( (cols - 42) / 2 ))

    tput cup "$start_row" "$start_col"
    echo "*========================================*"

    tput cup $((start_row + 2)) "$start_col"
    echo "|                                        |"

    tput cup $((start_row + 3)) "$start_col"
    echo "|         LINUX COMMAND MANAGER          |"

    tput cup $((start_row + 4)) "$start_col"
    echo "|                                        |"

    tput cup $((start_row + 5)) "$start_col"
    echo "*========================================*"

    tput cup $((start_row + 7)) "$start_col"
    echo "|          1. Create a File              |"

    tput cup $((start_row + 8)) "$start_col"
    echo "|          2. Create a Directory         |"

    tput cup $((start_row + 9)) "$start_col"
    echo "|          3. View Files and Directories |"

    tput cup $((start_row + 10)) "$start_col"
    echo "|          4. Copy a File                |"

    tput cup $((start_row + 11)) "$start_col"
    echo "|          5. Move or Rename a File      |"

    tput cup $((start_row + 12)) "$start_col"
    echo "|          6. Delete a File              |"

    tput cup $((start_row + 13)) "$start_col"
    echo "|          7. Search for a File          |"

    tput cup $((start_row + 14)) "$start_col"
    echo "|          8. View File Contents         |"

    tput cup $((start_row + 15)) "$start_col"
    echo "|          9. View Current Directory     |"

    tput cup $((start_row + 16)) "$start_col"
    echo "|         10. Recycle Bin                |"

    tput cup $((start_row + 17)) "$start_col"
    echo "|         11. Terminal Commands Quiz     |"

    tput cup $((start_row + 18)) "$start_col"
    echo "|         12. Exit                       |"

    tput cup $((start_row + 20)) "$start_col"
    echo "*========================================*"
}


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

mkdir -p "$HOME/.recycle_bin"

deleteFile() {
    echo "Enter filename to delete:"
    read -r file

    if [ -f "$file" ]; then
        mv -i -- "$file" "$HOME/.recycle_bin/"
    else
        echo "Error: File does not exist."
    fi
}

viewRecycleBin() {
    echo "Deleted files:"
    ls -A "$HOME/.recycle_bin"
}

restoreFile() {
    echo "Enter filename to restore:"
    read -r file

    if [ "$file" = "$(basename -- "$file")" ] &&
       [ -f "$HOME/.recycle_bin/$file" ]; then
        mv -i -- "$HOME/.recycle_bin/$file" .
    else
        echo "Error: File does not exist."
    fi
}

emptyRecycleBin() {
    echo "Permanently delete all files? (y/n)"
    read -r answer

    if [ "$answer" = "y" ]; then
        find "$HOME/.recycle_bin" -maxdepth 1 -mindepth 1 ! -type d -delete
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

terminalQuiz() {
    clear

    echo "=============================="
    echo "     TERMINAL COMMANDS QUIZ"
    echo "=============================="

    score=0
    total=10

    echo
    echo "Question 1:"
    echo "Which command displays files and folders?"
    echo "A. cd"
    echo "B. ls"
    echo "C. pwd"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Bb] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: B"
    fi

    echo
    echo "Question 2:"
    echo "Which command changes the current directory?"
    echo "A. cd"
    echo "B. ls"
    echo "C. rm"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Aa] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: A"
    fi

    echo
    echo "Question 3:"
    echo "Which command creates a folder?"
    echo "A. rm"
    echo "B. mkdir"
    echo "C. cat"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Bb] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: B"
    fi

    echo
    echo "Question 4:"
    echo "Which command shows your current directory?"
    echo "A. cp"
    echo "B. mv"
    echo "C. pwd"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Cc] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: C"
    fi

    echo
    echo "Question 5:"
    echo "Which command clears the terminal screen?"
    echo "A. clear"
    echo "B. ls"
    echo "C. cd"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Aa] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: A"
    fi

    echo
    echo "Question 6:"
    echo "Which command creates an empty file?"
    echo "A. cat"
    echo "B. touch"
    echo "C. pwd"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Bb] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: B"
    fi

    echo
    echo "Question 7:"
    echo "Which command copies a file?"
    echo "A. mv"
    echo "B. rm"
    echo "C. cp"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Cc] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: C"
    fi

    echo
    echo "Question 8:"
    echo "Which command moves or renames a file?"
    echo "A. mv"
    echo "B. ls"
    echo "C. cat"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Aa] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: A"
    fi

    echo
    echo "Question 9:"
    echo "Which command removes a file?"
    echo "A. mkdir"
    echo "B. rm"
    echo "C. pwd"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Bb] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: B"
    fi

    echo
    echo "Question 10:"
    echo "Which command displays file contents?"
    echo "A. cp"
    echo "B. cd"
    echo "C. cat"
    read -r -p "Your answer: " answer

    if [[ "$answer" == [Cc] ]]; then
        echo "Correct!"
        ((score++))
    else
        echo "Incorrect! Answer: C"
    fi

    percentage=$((score * 100 / total))

    echo
    echo "=============================="
    echo "       QUIZ COMPLETED"
    echo "=============================="

    echo "Score: $score out of $total"
    echo "Percentage: $percentage%"

    if [ "$percentage" -ge 80 ]; then
        echo "Grade: A"
    elif [ "$percentage" -ge 70 ]; then
        echo "Grade: B"
    elif [ "$percentage" -ge 60 ]; then
        echo "Grade: C"
    elif [ "$percentage" -ge 50 ]; then
        echo "Grade: D"
    else
        echo "Grade: F"
    fi

    if [ "$percentage" -ge 50 ]; then
        echo "Result: PASS"
    else
        echo "Result: FAIL"
    fi
}


while true
do
    mainMenu

    echo
    read -r -p "Please select an option (1-12): " choice || break

    case "$choice" in
        1) createFile ;;
        2) createDirectory ;;
        3) viewFiles ;;
        4) copyFile ;;
        5) moveFile ;;
        6) deleteFile ;;
        7) searchFile ;;
        8) viewContents ;;
        9) viewDirectory ;;
        10) recycleBin ;;
        11) terminalQuiz ;;
        12)
            echo "Thank you for using Linux Command Manager."
            break
            ;;
        *)
            echo "Error: Invalid menu option."
            ;;
    esac

    echo
    read -r -p "Press Enter to return to the main menu..."
done
