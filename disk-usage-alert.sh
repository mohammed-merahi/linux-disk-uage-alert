#!/bin/bash

THRESHOLD=80
ALERT_LOG="./disk_alerts.log"
DATE=$(date)
TO="admin@example.com"
SUBJECT="Disk Usage Alert on $(hostname)"
LOG="/var/log/disk_alert.log"

echo "Disk Usage Check - $DATE" >> "$ALERT_LOG"

# Get disk usage excluding tmpfs and loop devices
df -h --output=source,pcent,target | grep -vE 'tmpfs|loop' | tail -n +2 | while read line; do
  USAGE=$(echo "$line" | awk '{print $2}' | tr -d '%')
  MOUNT=$(echo "$line" | awk '{print $3}')
  DEVICE=$(echo "$line" | awk '{print $1}')

  if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "⚠️ ALERT: $DEVICE mounted on $MOUNT is at ${USAGE}% usage!" >> "$ALERT_LOG"
    BODY="Warning: $partition is at ${usage}% on $(date)"
    echo "$BODY" | mail -s "$SUBJECT" "$TO"
  fi
done

echo "----------------------------------------" >> "$ALERT_LOG"

