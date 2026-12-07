
#!/bin/bash

# Author: Chetanya Girotra
# Roll Number: 2601010185
# Purpose: Create a compressed folder backup

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

SOURCE=$(realpath "$1")
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_DIR/$BACKUP_FILE" \
    -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Backup filename: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $BACKUP_FILE - $SIZE" \
        >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed."

    echo "$TIMESTAMP - FAILED - $BACKUP_FILE" \
        >> "$BACKUP_DIR/backup.log"

    exit 1
fi
