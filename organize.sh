#!/bin/bash

BASE_DIR="/Users/rajivhenry/Documents/TheoWAF/Logs"
BACKUP_DIR="/Users/rajivhenry/Documents/TheoWAF/Logs_backup"

# 1. Create the backup directory automatically if it doesn't exist
mkdir -p "$BACKUP_DIR"

# 2. Copy the files
cp -v -a "$BASE_DIR/." "$BACKUP_DIR"

# 3. Create the report log
echo "test for file " >> "$BASE_DIR"/report.txt

#mv -v  "$BASE_DIR"/rep*.txt "$BACKUP_DIR"
