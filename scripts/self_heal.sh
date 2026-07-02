#!/bin/bash

SERVICES=("httpd" "sshd")
LOGFILE="/home/sasi/linux-self-healing-system/logs/heal.log"

for SERVICE in "${SERVICES[@]}"

do
	STATUS=$(systemctl is-active "$SERVICE")

	if [ "$STATUS" != "active" ]; then
		
		echo "$(date) -$SERVICE IS DOWN. Restarting..." >> "$LOGFILE"

		sudo systemctl restart "$SERVICE"

		NEW_STATUS=$(systemctl is-active "$SERVICE")

		if [ "$NEW_STATUS" = "active" ]; then

			echo "$(date) - $SERVICE restarted successfully." >> "$LOGFILE"

		else
			echo "$(date) - Failed to restart $SERVICE." >> "$LOGFILE"
			
	fi
	fi
done
