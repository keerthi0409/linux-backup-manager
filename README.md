# Linux Automated Backup Manager

## Project Overview

Linux Automated Backup Manager is a Bash-based project developed on Oracle Linux 9.9 to automate file and directory backups.

The script creates timestamped compressed archives, verifies backup integrity, records backup activities in log files, and automatically removes older backups based on a retention policy.

## Features

- Automatic project directory detection
- Source directory validation
- Automatic backup directory creation
- Timestamp-based backup filenames
- Compressed backups using `tar.gz`
- Backup creation error handling
- Backup integrity verification
- Backup file size reporting
- Logging of backup operations
- Automatic cleanup of old backup archives

## Project Structure

```text
linux-backup-manager/
│
├── source/
│   ├── employee.txt
│   ├── application.log
│   └── database_config.txt
│
├── backups/
│
├── logs/
│
├── scripts/
│   └── backup.sh
│
├── .gitignore
└── README.md
```

## Technologies Used

- Oracle Linux 9.9
- Bash Shell Scripting
- Git and GitHub

## Linux Commands Used

- `tar` - Create and inspect compressed backups
- `find` - Identify and remove old backup files
- `du` - Check backup file size
- `date` - Generate timestamps
- `mkdir` - Create directories
- `grep` - Search log entries
- `chmod` - Manage script permissions

## How to Run

### 1. Clone the repository

```bash
git clone https://github.com/keerthi0409/linux-backup-manager.git
```

### 2. Navigate to the project

```bash
cd linux-backup-manager
```

### 3. Make the script executable

```bash
chmod +x scripts/backup.sh
```

### 4. Execute the backup script

```bash
./scripts/backup.sh
```

## Backup Process

1. Detects the project directory automatically.
2. Checks whether the source directory exists.
3. Creates the required backup and log directories if missing.
4. Generates a timestamped backup filename.
5. Creates a compressed archive using `tar`.
6. Verifies that the archive is valid.
7. Records backup details and file size in the log.
8. Removes old timestamped backups according to the retention policy.

## Backup Retention Policy

The script uses the `find` command with `-mtime +6` to remove matching timestamped backup archives older than seven full 24-hour periods.

## Learning Outcomes

- Practical Bash scripting
- Linux file and directory management
- Shell exit status and error handling
- Backup automation
- Archive creation and verification
- Log management
- File retention management
- Git version control and GitHub collaboration

## Author

Keerthi Gopireddy
