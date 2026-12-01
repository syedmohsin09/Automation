#!/bin/bash

SOURCE="/opt/log"
DEST="/home/ec2-user/purge"

# Check source directory
if [ ! -d "$SOURCE" ]; then
    echo "Source directory does not exist!"
    exit 1
fi

# Create destination directory
mkdir -p "$DEST"

# Move files whose number is greater than 5
for file in "$SOURCE"/server*.log; do

    [ -f "$file" ] || continue

    name=$(basename "$file")
    num=${name#server}
    num=${num%.log}

    if [[ "$num" =~ ^[0-9]+$ ]] && (( num > 5 )); then
        mv "$file" "$DEST/"
        echo "$name moved based on filename"
    fi

done

# Move files older than 7200 minutes (5 days)
find "$SOURCE" -maxdepth 1 -type f -name "server*.log" -mmin +7200 -exec mv -t "$DEST" {} +

echo "Old log files moved successfully!"
