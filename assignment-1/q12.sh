#!/bin/bash
# Lowercase filenames in a directory without overwriting existing lowercase files.
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 directory"
  exit 1
fi
dir="$1"
if [ ! -d "$dir" ]; then
  echo "Directory '$dir' does not exist."
  exit 1
fi
shopt -s nullglob
for path in "$dir"/*; do
  if [ -f "$path" ]; then
    base=$(basename "$path")
    lower=$(echo "$base" | tr 'A-Z' 'a-z')
    if [ "$base" != "$lower" ]; then
      target="$dir/$lower"
      if [ -e "$target" ]; then
        echo "Warning: Not overwriting $lower"
      else
        mv -- "$path" "$target"
      fi
    fi
  fi
done
