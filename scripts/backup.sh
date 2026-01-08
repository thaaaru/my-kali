#!/bin/bash
# Backup all persistent data

set -e

BACKUP_DIR="backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${BACKUP_DIR}/kali-backup-${TIMESTAMP}.tar.gz"

echo "================================================"
echo "  Backing Up Kali Data"
echo "================================================"
echo ""

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Create backup
echo "Creating backup: $BACKUP_FILE"
tar -czf "$BACKUP_FILE" data/

# Get backup size
BACKUP_SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

echo ""
echo "================================================"
echo "  Backup Complete!"
echo "================================================"
echo ""
echo "Backup file: $BACKUP_FILE"
echo "Size: $BACKUP_SIZE"
echo ""
echo "To restore: tar -xzf $BACKUP_FILE"
echo ""
