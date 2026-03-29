#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Prince Goyal

# Define the directories you want to check
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "==============================="
echo " Disk and Permission Audit Report"
echo "==============================="

# Loop through each directory and check if it exists
for DIR in "${DIRS[@]}"; do
  if [ -d "$DIR" ]; then
    # Get permissions and size of the directory
    PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
    SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
    echo "$DIR => Permissions: $PERMS | Size: $SIZE"
  else
    echo "$DIR does not exist on this system"
  fi
done

# Optional: Check for the permissions of the configuration directory of VLC
VLC_CONFIG_DIR="/etc/vlc"

if [ -d "$VLC_CONFIG_DIR" ]; then
  VLC_PERMS=$(ls -ld $VLC_CONFIG_DIR | awk '{print $1, $3, $4}')
  echo "VLC Config Directory ($VLC_CONFIG_DIR) => Permissions: $VLC_PERMS"
else
  echo "VLC Config Directory does not exist or is not accessible."
fi

echo "==============================="
