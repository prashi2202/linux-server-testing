# Linux Server Testing

## 1. Introduction
- **Objective of Assignment:**  
  To configure, monitor, and manage a Linux server while implementing automation and security best practices.

- **Role:**  
  DevOps Engineer responsible for system monitoring, user management, and backup automation.

- **Note**
```
Each task directory includes a Word document containing step-by-step documentation, supported by screenshots illustrating the execution of the respective task.
```

# Repo structure

```
kubeadmin@Prashanths:~/herovired/linux/linux-server-testing$ tree
.
├── README.md
├── task1-system-monitoring
│   ├── Task1-System-Monitoring.docx
│   └── scripts
│       └── monitoring.sh
├── task2-user-mgmt-acl
│   └── Task2-User-mgmt-ACL.docx
└── task3-backup
    ├── Task3-backup.docx
    ├── backups
    │   ├── apache_backup_2026-03-19.tar.gz
    │   └── nginx_backup_2026-03-19.tar.gz
    ├── logs
    │   ├── apache_backup.log
    │   └── nginx_backup.log
    └── scripts
        ├── apache_backup.sh
        └── nginx_backup.sh

8 directories, 11 files
```

---

## 2. Task 1 – Monitoring

### Tools Installed
```
- `htop`
- `nmon`
```

### Commands Used
```
- `df` – Disk space usage
- `du` – Directory size usage
- `ps` – Process status
```
### Screenshots included in the word document
Include the following:
```
- `htop` output
- `df -h` output
- System log file snapshot
```

---

## Task 2 – User Management

### User Creation Commands
- Commands used to create users and assign them to groups

### Directory Structure
- Home directories created under `/home/`

### Permission Model
- Role-based access using Linux permissions

### Password Policy
- Password aging and expiration configured using `chage`

### Verification Commands
```bash
ls -ld /home/*
chage -l <username>
```
---

## 4. Task 3 – Backup
### Script Explanation

- Backup script created using tar to archive important directories
- Script includes logging mechanism for tracking execution status

### Cron Configuration
- Cron job scheduled to run backups automatically (e.g., daily/weekly)

Example:
```
crontab -e
0 2 * * * /path/to/backup_script.sh
```
### Backup Naming Convention

- Backups are named using timestamps for uniqueness
- Example:
```
backup_YYYYMMDD_HHMM.tar.gz
```
## Verification Method

- Verified backup files in the backup directory
- Checked log file for successful execution

## Outputs to Include
```
ls -lh /backups
cat /var/log/nginx_backup.log
cat /var/log/apache_backup.log
```

# 5. Challenges Faced

```
- Permission denied error while writing logs to /var/log/
- Understanding permission model and user isolation
- Script execution errors as both apache and nginx were not installed on the WSL node.
```
