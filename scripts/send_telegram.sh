#!/bin/bash

# Load Telegram configuration

source /home/sasi/linux-self-healing-system/config/telegram.conf

MESSAGE="$1"

curl  -X POST "https://api.telegram.org/bot${BOT_TOKEN}/sendMessage"  -d chat_id="${CHAT_ID}"  -d text="${MESSAGE}" 
