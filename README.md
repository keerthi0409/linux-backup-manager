# Linux Automated Backup Manager

## Project Overview
A Bash-based automated backup management tool developed on Oracle Linux 9.9. It creates timestamped compressed backups of source files, verifies backup integrity, records operations in log files, and removes old backups automatically.

## Features
- Automatic source and project directory detection
- Source directory validation
- Timestamp-based backup naming
- Compressed backups using `tar.gz`
- Backup creation error handling
- Backup integrity verification
- Backup size reporting
- Logging of backup operations
- Automatic cleanup of old backups (retention policy)

## Project Structure

```text
linux-backup-manager/
├── source/
│   ├── employee.txt
│   ├── application.log
│   └── database_config.txt
├── backups/
├── logs/
├── scripts/
│   └── backup.sh
├── .gitignore
└── README.md
```

## Technologies Used
- Oracle Linux 9.9
- Bash Shell Scripting
- Linux Commands: `tar`, `find`, `du`, `date`, `mkdir`
- Git and GitHub

## How to Run

1. Clone the repository.
2. Navigate to the project directory.
3. Make the script executable:

```bash
chmod +x scripts/backup.sh
```

4. Run the backup:

```bash
./scripts/backup.sh
```

## Backup Retention

The script automatically removes timestamped backup archives older than the configured retention period.

## Learning Outcomes
- Bash scripting and automation
- Linux file and directory management
- Exit status and error handling
- Archive creation and verification
- Log management
- Git version control

