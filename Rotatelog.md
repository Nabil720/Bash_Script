# Log Rotation and Compression Script

This script handles the rotation of log files for an application, including backing up the current log, rotating logs using `logrotate`, truncating the active log file, and compressing the archived logs.

---

## Script Content

```bash
#!/bin/bash

# Define variables
LOG_DIR="/var/log/myapp"
LOG_FILE="$LOG_DIR/my_app.log"
ARCHIVE_DIR="$LOG_DIR/archive"
LOG_ROTATE_CONF="/etc/logrotate.d/myapp"

# Ensure the archive directory exists
mkdir -p "$ARCHIVE_DIR"

# Create a backup of the current log file before rotating
cp "$LOG_FILE" "$ARCHIVE_DIR/my_app.log-$(date +'%Y%m%d-%H%M%S').bak"

# Use logrotate to rotate logs based on the configuration
logrotate -f "$LOG_ROTATE_CONF"

# Check if logrotate was successful
if [ $? -eq 0 ]; then
    echo "Log rotation completed successfully."
else
    echo "Log rotation failed."
    exit 1
fi

# Ensure the log file is truncated (empty)
truncate -s 0 "$LOG_FILE"

# Ensure that the log file is now empty and that it continues being written to by the service
if [ ! -s "$LOG_FILE" ]; then
    echo "Log file is empty and ready for new logs."
else
    echo "Failed to empty the log file."
    exit 1
fi

# Compress the old logs in the archive folder (optional step to compress if not already done by logrotate)
gzip "$ARCHIVE_DIR/my_app.log-$(date +'%Y%m%d-%H%M%S').bak"

# Done
echo "Log rotation and compression completed."
