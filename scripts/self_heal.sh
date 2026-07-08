#!/bin/bash

CONFIG_FILE="/home/sasi/linux-self-healing-system/config/services.conf"
LOGFILE="/home/sasi/linux-self-healing-system/logs/heal.log"
TELEGRAM_SCRIPT="/home/sasi/linux-self-healing-system/scripts/send_telegram.sh"
while read -r SERVICE

do
	STATUS=$(systemctl is-active "$SERVICE")

	if [ "$STATUS" != "active" ]; then
		
		echo "$(date '+%Y-%m-%d %H:%M:%S') -$SERVICE IS DOWN. Restarting..." >> "$LOGFILE"

		 systemctl restart "$SERVICE"

		NEW_STATUS=$(systemctl is-active "$SERVICE")

		if [ "$NEW_STATUS" = "active" ]; then

			echo "$(date '+%Y-%m-%d %H:%M:%S') - $SERVICE restarted successfully." >> "$LOGFILE"

	"$TELEGRAM_SCRIPT" "[$HOSTNAME] $SERVICE restarted succesfully at $(date '+%Y-%m-%d %H:%M:%S')"

		else
			echo "$(date '+%Y-%m-%d %H:%M:%S') - Failed to restart $SERVICE." >> "$LOGFILE"

	"$TELEGRAM_SCRIPT" "[$HOSTNAME] ALERT: Failed to restart $SERVICE at $(date '+%Y-%m-%d %H:%M:%S')"
			
	fi
	fi

done < "$CONFIG_FILE" 

#Run disk monitoring
#/home/sasi/linux-self-healing-system/scripts/disk_monitor.sh
