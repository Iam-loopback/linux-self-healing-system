#!/bin/bash

#Load email configuraiton

source /home/sasi/linux-self-healing-system/config/email.conf


# Send the email

echo "$BODY" | s-nail -s "$SUBJECT" \
	
	
	-S smtp-use-starttls \

        -S smtp=auth=login \
	
	-S smtp="smtp.gmail.com:587" \

	-S smtp-auth-user="$EMAIL" \
	
	-S smtp-auth-password="$APP_PASSWORD" \

	-S from="$EMAIL" \

	"$TO_EMAIL"
