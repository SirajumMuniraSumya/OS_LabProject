#!/bin/bash

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DATA_DIR="$ROOT_DIR/data"

BACKUP_DIR="$ROOT_DIR/backups"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

DEST="$BACKUP_DIR/backup_$DATE"


mkdir -p "$DEST"

cp "$DATA_DIR"/*.txt "$DEST/"

echo "================================"

echo "       BACKUP COMPLETED"

echo "================================"

echo "Backup Location:"

echo "$DEST"