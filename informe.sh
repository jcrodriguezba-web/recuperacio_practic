#!/bin/bash

if [ $# -ne 1 ]; then
    echo 'Us: ./alarma.sh "missatge"'
    exit 1
fi

source ~/.telegrambot/config

MISSATGE="$1
[$(date)]"

curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
-d chat_id="$CHAT_ID" \
-d text="$MISSATGE" > /dev/null

if [ $? -eq 0 ]; then
    echo "Missatge enviat correctament"
else
    echo "Error en enviar el missatge"
fi
