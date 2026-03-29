#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Prince Goyal

# Prompt the user to answer 3 questions
echo "Answer the following questions to generate your open-source manifesto."

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# Get the current date
DATE=$(date '+%d %B %Y')

# Define output file
OUTPUT="manifesto_$(whoami).txt"

# Create the manifesto content
echo -e "\nOpen Source Manifesto\n" > $OUTPUT
echo "Date: $DATE" >> $OUTPUT
echo "=====================" >> $OUTPUT
echo "I use $TOOL every day, which gives me the freedom to $FREEDOM." >> $OUTPUT
echo "I would build $BUILD and share it freely to contribute to the open-source community." >> $OUTPUT
echo "=====================" >> $OUTPUT
echo -e "\nThis manifesto represents my commitment to the ideals of open-source software."

# Display the manifesto
cat $OUTPUT

# Notify the user
echo -e "\nManifesto saved to $OUTPUT"
