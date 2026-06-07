#!/bin/bash
# Ask for a word and a file name, then display the occurrence count.
read -rp "Enter word to search: " word
read -rp "Enter filename: " file
if [ ! -f "$file" ]; then
  echo "File '$file' not found."
  exit 1
fi
count=$(awk -v w="$word" '{ for (i=1; i<=NF; i++) if ($i == w) c++ } END { print c+0 }' "$file")
echo "The word '$word' occurs $count times in $file."
