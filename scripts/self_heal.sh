#!/bin/bash

CONFIG_FILE="/home/sasi/linux-self-healing-system/config/services.conf"
LOGFILE="/home/sasi/linux-self-healing-system/logs/heal.log"

while read -r SERVICE

do
	STATUS=$(systemctl is-active "$SERVICE")

	if [ "$STATUS" != "active" ]; then
		
		echo "$(date '+%Y-%m-%d %H:%M:%S') -$SERVICE IS DOWN. Restarting..." >> "$LOGFILE"

		 systemctl restart "$SERVICE"

		NEW_STATUS=$(systemctl is-active "$SERVICE")

		if [ "$NEW_STATUS" = "active" ]; then

			echo "$(date '+%Y-%m-%d %H:%M:%S') - $SERVICE restarted successfully." >> "$LOGFILE"

		else
			echo "$(date '+%Y-%m-%d %H:%M:%S') - Failed to restart $SERVICE." >> "$LOGFILE"
			
	fi
	fi

done < "$CONFIG_FILE" 
