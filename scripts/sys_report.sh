HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "Current User: $USER"
echo "Disk Usage of /:"
df -h /
