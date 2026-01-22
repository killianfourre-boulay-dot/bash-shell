#!/bin/bash

USER="laplateforme"
BACKUP_DIR="$HOME/Backup"
mkdir -p $BACKUP_DIR
CONNECTION_COUNT=$(who | grep -w "$USER" | wc -l)
DATE=$(date +"%d-%m-%Y-%H:%M")
OUTPUT_FILE="$BACKUP_DIR/number_connection-$DATE.txt"
echo "Nombre de connexions actives de l'utilisateur $USER : $CONNECTION_COUNT" > $OUTPUT_FILE
tar -czf "$BACKUP_DIR/number_connection-$DATE.tar.gz" -C "$BACKUP_DIR" "number_connection-$DATE.txt"
rm "OUTPUT_FILE"
	
