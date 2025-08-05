#!/bin/bash

# Directory to process (defaults to current directory)
DIR="${1:-.}"

# Quality setting for WebP (adjust as needed)
QUALITY=80

# Supported extensions (case-insensitive)
EXTENSIONS=("*.jpg" "*.jpeg" "*.png")

# Loop through supported extensions
for ext in "${EXTENSIONS[@]}"; do
    find "$DIR" -maxdepth 1 -type f -iname "$ext" | while read -r file; do
        filename=$(basename "$file")
        base="${filename%.*}"
        output="${DIR}/${base}.webp"

        echo "Converting: $file -> $output"
        cwebp -q $QUALITY "$file" -o "$output"
    done
done

echo "Conversion to .webp complete for .jpg, .jpeg, and .png files."
