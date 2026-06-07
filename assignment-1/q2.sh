#!/bin/bash
# Rename all uppercase filenames in the current directory to lowercase.
for f in *; do
  if [ -f "$f" ]; then
    lower=$(echo "$f" | tr 'A-Z' 'a-z')
    if [ "$f" != "$lower" ]; then
      if [ -e "$lower" ]; then
        echo "Skipping '$f' because '$lower' already exists"
      else
        mv -- "$f" "$lower"
      fi
    fi
  fi
done
