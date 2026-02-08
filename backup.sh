


#!/bin/bash 

#define variables for org 
SOURCE_FILE="log.txt" 
BACKUP_DIR="backups"

#Create dummy log file if doesnt exirs 
if [ !-f "$SOURCE_FILE"]; then
echo "Create initial log file..." 
echo "This is a log entry from $(date)" > "$SOURCE_FILE"
fi

# Create backup directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir "$BACKUP_DIR"
fi

# Perform the backup with a timestamp
cp "$SOURCE_FILE" "$BACKUP_DIR/log_backup_$(date +%Y%m%d_%H%M%S).txt"

echo "Backup of $SOURCE_FILE completed successfully in $BACKUP_DIR/"
