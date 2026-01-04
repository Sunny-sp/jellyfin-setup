#!/bin/bash

MOVIE_DIR="/mnt/my-storage/sunny/jellyfin/media/movies/kids"

cd "$MOVIE_DIR" || exit 1

echo "Scanning $MOVIE_DIR for loose video files..."

# Find files by extension using -iname for case-insensitive glob
find . -maxdepth 1 -type f \( \
  -iname "*.mp4" -o \
  -iname "*.mkv" -o \
  -iname "*.avi" -o \
  -iname "*.mov" \
\) | while read -r file; do
    filename=$(basename "$file")
    name="${filename%.*}"

    mkdir -p "$name"
    mv "$file" "$name/"
    echo "Moved '$filename' to '$name/'"
done

