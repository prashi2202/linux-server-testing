#!/bin/bash

LOG_FILE="/var/log/sys_monitor.log"

echo "===== $(date) =====" >> $LOG_FILE
echo "CPU & Memory Usage:" >> $LOG_FILE
top -b -n1 | head -20 >> $LOG_FILE

echo "Disk Usage:" >> $LOG_FILE
df -h >> $LOG_FILE

echo "Top Processes:" >> $LOG_FILE
ps aux --sort=-%cpu | head -10 >> $LOG_FILE

echo "" >> $LOG_FILE