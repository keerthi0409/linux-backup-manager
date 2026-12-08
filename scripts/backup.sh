
#!/bin/bash

# --------------------------------
# Project Directory Configuration
# --------------------------------

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

SOURCE_DIR="$PROJECT_DIR/source"
BACKUP_DIR="$PROJECT_DIR/backups"
LOG_DIR="$PROJECT_DIR/logs"

LOG_FILE="$LOG_DIR/backup.log"

# --------------------------------
# Validate Directories
# --------------------------------

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Source directory is missing: $SOURCE_DIR"
    echo "Backup failed: Source directory missing at $(date)" >> "$LOG_FILE"
    exit 1
fi

if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR" || {
        echo "Unable to create backup directory"
        exit 1
    }
fi

if [ ! -d "$LOG_DIR" ]; then
    mkdir -p "$LOG_DIR" || {
        echo "Unable to create log directory"
        exit 1
    }
fi

echo "Backup started at: $(date)" >> "$LOG_FILE"

# --------------------------------
# Generate Backup Filename
# --------------------------------

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')

BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

echo "Project Directory: $PROJECT_DIR"
echo "Source Directory: $SOURCE_DIR"
echo "Backup Directory: $BACKUP_DIR"
echo "Backup Timestamp: $TIMESTAMP"
echo "Backup File: $BACKUP_FILE"

# --------------------------------
# Create Backup
# --------------------------------

if tar -czvf "$BACKUP_FILE" -C "$SOURCE_DIR" .; then

    echo "Tar command executed successfully"

else

    echo "Tar command failed"
    echo "Backup failed at $(date)" >> "$LOG_FILE"
    exit 1

fi

# --------------------------------
# Verify Backup
# --------------------------------

if [ -s "$BACKUP_FILE" ] && tar -tzf "$BACKUP_FILE" > /dev/null; then

    echo "Backup created and verified successfully"

    BACKUP_SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup Size: $BACKUP_SIZE"

    echo "Backup completed successfully: $BACKUP_FILE" >> "$LOG_FILE"
    echo "Backup Size: $BACKUP_SIZE" >> "$LOG_FILE"

else

    echo "Backup verification failed"
    echo "Backup verification failed at $(date)" >> "$LOG_FILE"
    exit 1

fi

# --------------------------------
# Backup Retention (7 Days)
# --------------------------------

find "$BACKUP_DIR" \
    -type f \
    -name "backup_*.tar.gz" \
    -mtime +6 \
    -print \
    -delete >> "$LOG_FILE" 2>&1

echo "Backup retention cleanup completed at: $(date)" >> "$LOG_FILE"

echo "Backup process completed successfully"

