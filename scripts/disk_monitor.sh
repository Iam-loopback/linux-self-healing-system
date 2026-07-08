#!/bin/bash


LOGFILE="/home/sasi/linux-self-healing-system/logs/heal.log"
TELEGRAM_SCRIPT="/home/sasi/linux-self-healing-system/scripts/send_telegram.sh"
HOSTNAME=$(hostname)
source /home/sasi/linux-self-healing-system/config/disk.conf

CURRENT_USAGE=$(df -P "$MONITOR_PATH" |  awk 'NR==2 {gsub("%","",$5); print $5}' )


echo "Current Disk Usage: ${CURRENT_USAGE}%"

if [ "$CURRENT_USAGE" -ge "$DISK_THRESHOLD" ]; then
         
	echo "$(date '+%Y-%m-%d %H:%M:%S') - Disk usage on $MONITOR_PATH is ${CURRENT_USAGE}%." >> "$LOGFILE"
	
	"$TELEGRAM_SCRIPT" "[$HOSTNAME] ALERT: Disk usage on $MONITOR_PATH is ${CURRENT_USAGE}%  (Threshold: ${DISK_THRESHOLD}%)"
 else 
	 echo "$(date '+%Y-%d-%m %H:%M:%S') - Disk usage is normal (${CURRENT_USAGE}%)." >> "$LOGFILE"

fi	


