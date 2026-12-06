#!/usr/bin/env bash
# Author: Tanishka Bisht
# Purpose: Create a timestamped compressed backup of a source folder.

set -u

source_folder="${1:-}"

if [[ -z "$source_folder" ]]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

if [[ ! -d "$source_folder" ]]; then
  echo "Error: folder does not exist: $source_folder"
  exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir" || {
  echo "Error: could not create backup directory."
  exit 1
}

timestamp="$(date +'%Y-%m-%d_%H-%M-%S')"
archive="$backup_dir/backup_${timestamp}.tar.gz"
log_file="$backup_dir/backup.log"

if tar -czf "$archive" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"; then
  archive_size="$(du -h "$archive" | awk '{print $1}')"
  echo "Backup created successfully: $archive"
  echo "Backup size: $archive_size"
  printf '%s | SUCCESS | %s | %s\n' "$(date +'%Y-%m-%d %H:%M:%S')" "$archive" "$archive_size" >> "$log_file"
else
  echo "Error: backup creation failed."
  printf '%s | FAILURE | %s\n' "$(date +'%Y-%m-%d %H:%M:%S')" "$source_folder" >> "$log_file"
  exit 1
fi
#!/bin/bash

# Backup Script for DeveloperPortfolio

if [ -z "$1" ]; then
    echo "Error: Please provide a folder path."
    echo "Usage: ./backup.sh folder_name"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FOLDER_NAME=$(basename "$SOURCE")
BACKUP_FILE="$BACKUP_DIR/${FOLDER_NAME}_backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$FOLDER_NAME"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "File: $BACKUP_FILE"
    echo "Size: $SIZE"

    echo "$(date): $BACKUP_FILE | Size: $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    exit 1
fi
