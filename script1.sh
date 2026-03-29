#!/bin/bash
# Script 1: System Identity Report
# Author: Prince Goyal | Course: Open Source Software

# --- Variables ---
STUDENT_NAME="Prince Goyal"
SOFTWARE_CHOICE="VLC Media Player"

# --- System info ---
KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
DISTRO=$(lsb_release -d | cut -f2-)   # Get the distribution name
DATE=$(date +"%d-%m-%Y")               # Current date

# --- Display ---
echo "==============================="
echo " Open Source Audit — $STUDENT_NAME"
echo "==============================="
echo "Kernel  : $KERNEL"
echo "User    : $USER_NAME"
echo "Uptime  : $UPTIME"
echo "Distro  : $DISTRO"
echo "Date    : $DATE"
echo "Software Choice: $SOFTWARE_CHOICE"
echo "==============================="
# TODO: Add license message for VLC
echo "License: VLC is licensed under the GPL-2.0 license."
