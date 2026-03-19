#!/bin/bash

DATE=$(date +%F)
BACKUP_FILE="/backups/apache_backup_$DATE.tar.gz"
LOG_FILE="/var/log/apache_backup.log"

tar -czf $BACKUP_FILE /etc/apache2 /var/www/html

echo "Backup created: $BACKUP_FILE" >> $LOG_FILE

# Verify
tar -tzf $BACKUP_FILE >> $LOG_FILE
