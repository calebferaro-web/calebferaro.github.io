ture: Recycle Bin
# Project: Linux Command Manager
# By: Caleb Feraro
# Purpose: Store, view, restore and delete files.
#=====================================================

mkdir -p ~/.recycle_bin

# Delete a file
deleteFile() {
    echo "Enter filename to delete:"
    read -r file

    if [ -f "$file" ]; then
        mv -i -- "$file" ~/.recycle_bin/
    else
        echo "Error: File does not exist."
    fi
}

# View deleted files
viewRecycleBin() {
    echo "Deleted files:"
    ls -A ~/.recycle_bin
}

# Restore a file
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

# Empty the Recycle Bin
emptyRecycleBin() {
    echo "Permanently delete all files? (y/n)"
    read -r answer

    if [ "$answer" = "y" ]; then
        find ~/.recycle_bin -maxdepth 1 -mindepth 1 ! -type d -delete
    else
        echo "Deletion cancelled."
    fi
}

# Recycle Bin menu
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
            1)
                viewRecycleBin
                ;;
            2)
                restoreFile
                ;;
            3)
                emptyRecycleBin
                ;;
            4)
                break
                ;;
            *)
                echo "Error: Invalid option."
                ;;
        esac
    done
}

