

REPORT_DIR="$HOME/cloud-projects/system-health-checker/reports"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="$REPORT_DIR/health-report-$TIMESTAMP.txt"

#creates reports directory if missing 
mkdir -p "$REPORT_DIR"

#Send output to the terminal
exec > >(tee "$REPORT_FILE") 2>&1

echo "======================================"
echo "      LINUX SYSTEM HEALTH CHECK       "
echo "======================================"


echo ""
echo "Current Date and Time"
date

echo ""
echo "Hostname:"
hostname

echo""
echo "Disk usage "
df -h /

DISK_USAGE=$(df / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

if ["$DISK_USAGE" -ge 80 ]; then
  echo "WARNIMG: Disk usage is ${DISK_USAGE}%!"
else
  echo "OK: Disk usage is ${DISK_USAGE}%."
fi

echo ""
echo "Memory Usage"
free -h

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100 }')

if ["$MEMORY_USAGE" -ge 80 ]; then
  echo "WARNIMG: Memory usage is ${MEMORY_USAGE}%!"
else 
  echo "OK: Memory usage is ${MEMORY_USAGE}%."
fi


echo ""
echo "System Uptime"
uptime

echo "========================================="
echo "Health check completed!"
echo "Report saved to : $REPORT_FILE"
echo "========================================"




