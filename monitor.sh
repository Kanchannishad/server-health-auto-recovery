#!/bin/bash

LOG="logs/health.log"
DATE=$(date)

echo "==============================" >> $LOG
echo "Health Check: $DATE" >> $LOG

echo "CPU Load:" >> $LOG
uptime >> $LOG

echo "Memory Usage:" >> $LOG
free -h >> $LOG

echo "Disk Usage:" >> $LOG
df -h >> $LOG
