SOURCE="$HOME/cloud-projects/system-health-checker"
BACKUP_DIR="$HOME/cloud-projects/backup-system/backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/system-health-$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "Starting backup...."

#check that that source folder exists

if [ ! -d "$SOURCE" ]; then
  echo "ERROR:Source folder already exist: $SOURCE"
   exit 1
fi

#create composed backup



if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then 
     echo "BAckup Successful!"
     echo "Backup location : $BACKUP_FILE"
     echo "Bckup size :"
ls -lh "$BACKUP_FILE"
else 
echo "ERROR: Backup failed !"
exit 1
fi 

