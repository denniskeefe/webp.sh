#!/bin/bash

# Directory to process (defaults to current directory)
DIR="${1:-.}"

# Quality setting for WebP
QUALITY=80

# Supported extensions (case-insensitive)
EXTENSIONS=("*.jpg" "*.jpeg" "*.png")

# Loop through all supported extensions
for ext in "${EXTENSIONS[@]}"; do
    find "$DIR" -maxdepth 1 -type f -iname "$ext" | while read -r file; do
        filename=$(basename "$file")
        base="${filename%.*}"
        output="${DIR}/${base}.webp"

        # Check if .webp already exists
        if [ -f "$output" ]; then
            echo "Skipping (already exists): $output"
            continue
        fi

        echo "Converting: $file -> $output"
        cwebp -q $QUALITY "$file" -o "$output"
    done
done

echo "Conversion complete. Existing .webp files were skipped."
