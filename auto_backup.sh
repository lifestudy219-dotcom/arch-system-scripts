#!/bin/bash

SOURCE="/home/poly"
DEST="/home/poly/backups"
mkdir -p $DEST
tar -czf $DEST/backup_$(date +%Y%m%m_%H%M).tar.gz $SOURCE/*.sh 2>/dev/null
echo "Backup completed at $(date)"
