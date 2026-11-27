#!/bin/bash
#===============================================
# Feature 1: Main Menu
# Project: Linux Command Manager
# By: Preetinder
# Purpose: Display a stylized centered main menu
#===============================================

clear

rows=$(tput lines)
cols=$(tput cols)

start_row=$(( (rows - 20) / 2 ))
start_col=$(( (cols - 42) / 2 ))

tput cup $start_row $start_col
echo "*========================================*"

tput cup $((start_row + 2)) $start_col
echo "|                                        |"

tput cup $((start_row + 3)) $start_col
echo "|         LINUX COMMAND MANAGER          |"

tput cup $((start_row + 4)) $start_col
echo "|                                        |"

tput cup $((start_row + 5)) $start_col
echo "*========================================*"

tput cup $((start_row + 7)) $start_col
echo "|          1. Create a File              |"

tput cup $((start_row + 8)) $start_col
echo "|          2. Create a Directory         |"

tput cup $((start_row + 9)) $start_col
echo "|          3. View Files and Directories |"

tput cup $((start_row + 10)) $start_col
echo "|          4. Copy a File                |"

tput cup $((start_row + 11)) $start_col
echo "|          5. Move or Rename a File      |"

tput cup $((start_row + 12)) $start_col
echo "|          6. Delete a File              |"

tput cup $((start_row + 13)) $start_col
echo "|          7. Search for a File          |"

tput cup $((start_row + 14)) $start_col
echo "|          8. View File Contents         |"

tput cup $((start_row + 15)) $start_col
echo "|          9. View Current Directory     |"

tput cup $((start_row + 16)) $start_col
echo "|         10. Recycle Bin                |"

tput cup $((start_row + 17)) $start_col
echo "|         11. Exit                       |"

tput cup $((start_row + 19)) $start_col
echo "*========================================*"
