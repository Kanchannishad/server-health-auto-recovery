#!/bin/bash

LOG="logs/recovery.log"
DATE=$(date)

SERVICE="nginx"

if systemctl is-active --quiet $SERVICE; then
    echo "$DATE : $SERVICE is running" >> $LOG
else
    echo "$DATE : $SERVICE is DOWN. Restarting..." >> $LOG
    sudo systemctl restart $SERVICE

    if systemctl is-active --quiet $SERVICE; then
        echo "$DATE : $SERVICE restarted successfully" >> $LOG
    else
        echo "$DATE : FAILED to restart $SERVICE" >> $LOG
    fi
fi
