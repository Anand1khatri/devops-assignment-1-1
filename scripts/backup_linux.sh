SRC="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
if [ ! -d "$SRC" ]; then
    echo "Error: Source folder $SRC does not exist." >&2
    exit 1
fi
mkdir -p "$BACKUP_DIR"
ARCHIVE="$BACKUP_DIR/linux-$TIMESTAMP.tar.gz"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup created: $ARCHIVE"
