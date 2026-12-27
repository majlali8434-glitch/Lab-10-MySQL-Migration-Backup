#!/bin/bash
# Script d'automatisation de migration MySQL : universite_dev -> universite_prod

DB_USER="root"
SRC_DB="universite_dev"
DEST_DB="universite_prod"
BACKUP_DIR="./backups"
DATE=$(date +"%Y%m%d_%H%M%S")
DUMP_FILE="$BACKUP_DIR/${SRC_DB}_${DATE}.sql"

mkdir -p "$BACKUP_DIR"

echo "1. Export de la base $SRC_DB..."
mysqldump -u "$DB_USER" -p --routines --triggers --events "$SRC_DB" > "$DUMP_FILE"

if [ $? -eq 0 ]; then
  echo "2. Export reussi : $DUMP_FILE"
  echo "3. Import dans la base $DEST_DB..."
  mysql -u "$DB_USER" -p "$DEST_DB" < "$DUMP_FILE"
  if [ $? -eq 0 ]; then
    echo "Migration terminee avec succes !"
  else
    echo "Erreur lors de l'import."
  fi
else
  echo "Erreur lors de l'export."
fi