#!/bin/bash

BASE_DIR="/Users/rajivhenry/Documents/TheoWAF/Logs"
BACKUP_DIR="/Users/rajivhenry/Documents/TheoWAF/Logs_backup"

# 1. Create the backup directory automatically if it doesn't exist
mkdir -p "$BACKUP_DIR"

# 2. Copy the files
cp -v -a "$BASE_DIR/." "$BACKUP_DIR"

# 3. Create the report log
echo "The winds howl fierce, but mountains know their worth,
Each gust a lesson, every tremor embraced,
Through valleys dark, their shadows stretch and guide,
For nature’s wrath, they hold a truth sublime,
In silence they withstand, with solid resolve,
A testament, the heart must stand like stone." >> "$BASE_DIR"/report.txt

mv -v  "$BASE_DIR"/rep*.txt "$BACKUP_DIR"
