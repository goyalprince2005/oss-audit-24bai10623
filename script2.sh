#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Prince Goyal

# Specify the package name you want to check (e.g., "vlc", "httpd", etc.)
PACKAGE="vlc"

# Check if the package is installed using dpkg
if dpkg -l | grep -q $PACKAGE; then
  echo "$PACKAGE is installed."
  dpkg -s $PACKAGE | grep -E 'Version|License|Description'
else
  echo "$PACKAGE is NOT installed."
fi

# Optional: Display a brief description/philosophy based on the package
case $PACKAGE in
  httpd)
    echo "Apache: The web server that built the open internet" ;;
  mysql)
    echo "MySQL: Open-source database at the heart of millions of apps" ;;
  vlc)
    echo "VLC: Free and open-source cross-platform multimedia player" ;;
  *)
    echo "$PACKAGE: Open-source software" ;;
esac
