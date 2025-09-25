# Remote File Zipping and Transfer Script

This script automates the process of zipping a file on a remote server and then transferring the zipped file to another server.

---

## Script Overview

```bash
#!/bin/bash

# Variables
REMOTE_USER="vagrant"
REMOTE_HOST="192.168.121.160"
REMOTE_FILE="nabil.txt"
ZIP_NAME="nabil.zip"

# Server to send the zip file to
DEST_USER="vagrant"
DEST_HOST="192.168.121.40"

# Step 1: SSH into the remote server and zip the file
echo "Connecting to the remote server and zipping the file..."

ssh $REMOTE_USER@$REMOTE_HOST << EOF
  cd ~
  zip $ZIP_NAME $REMOTE_FILE
  echo "File $REMOTE_FILE has been zipped as $ZIP_NAME."
EOF

# Step 2: Copy the zipped file to the new server
echo "Sending the zip file to the destination server..."
scp $REMOTE_USER@$REMOTE_HOST:~/$ZIP_NAME $DEST_USER@$DEST_HOST:~

echo "Operation completed."


