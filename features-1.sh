#!/bin/bash
#===============================================
# Feature 1: Main Menu
# Project: Linux Command Manager
# By: Preetinder
# Purpose: Display the main menu using tput and cup
#===============================================

clear

tput cup 2 10
echo "=================================="
tput cup 3 10
echo "       LINUX COMMAND MANAGER"
tput cup 4 10
echo "=================================="

tput cup 6 10
echo "1. Create a File"
tput cup 7 10
echo "2. Create a Directory"
tput cup 8 10
echo "3. View Files and Directories"
tput cup 9 10
echo "4. Copy a File"
tput cup 10 10
echo "5. Move or Rename a File"
tput cup 11 10
echo "6. Delete a File"
tput cup 12 10
echo "7. Search for a File"
tput cup 13 10
echo "8. View File Contents"
tput cup 14 10
echo "9. View Current Directory"
tput cup 15 10
echo "10. Recycle Bin"
tput cup 16 10
echo "11. Exit"

tput cup 18 10
echo "==================================