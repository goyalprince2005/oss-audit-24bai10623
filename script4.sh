#!/bin/bash
# Script 4: Log File Analyzer
# Author: Prince Goyal

# Check if log file is provided as argument
if [ -z "$1" ]; then
  echo "Error: No log file provided."
  echo "Usage: $0 <log_file> [keyword]"
  exit 1
fi

LOGFILE=$1
KEYWORD=${2:="error"}  # Default keyword is 'error'
COUNT=0

# Check if log file exists
if [ ! -f "$LOGFILE" ]; then
  echo "Error: File $LOGFILE not found."
  exit 1
fi

# Search for the keyword in the log file and count occurrences
while IFS= read -r LINE; do
  if echo "$LINE" | grep -iq "$KEYWORD"; then
    COUNT=$((COUNT + 1))
  fi
done < "$LOGFILE"

# Display the result
echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE"

# Optionally, show the last 5 lines containing the keyword
if [ $COUNT -gt 0 ]; then
  echo "Here are the last 5 lines containing the keyword '$KEYWORD':"
  grep -i "$KEYWORD" "$LOGFILE" | tail -n 5
fi
