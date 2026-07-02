#!/bin/bash

SERVICE="httpd"
LOGFILE="/home/sasi/linux-self-healing-system/logs/heal.log"

STATUS=$(systemctl is-active $SERVICE)

if [ "$STATUS" != "active" ]; then
	echo "$(date) - $SERVICE is DOWN. Restarting..." >> $LOGFILE

	systemctl restart $SERVICE

	NEW_STATUS=$(systemctl is-active $SERVICE)
	

	if [ "$NEW_STATUS" == "active" ]; then
		
		echo "$(date) - $SERVICE restarted successfully." >> $LOGFILE
	else
		echo "$(date) - Failed to restart $SERVICE." >> $LOGFILE
fi

else
	echo "$(date) - $SERVICE is running normally." >> $LOGFILE 
	fi
				
