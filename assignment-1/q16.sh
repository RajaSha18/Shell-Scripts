#!/bin/bash
# Print words from FILE whose first and last character are the same.
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 FILE"
  exit 1
fi
awk '{
  for (i=1; i<=NF; i++) {
    word=$i
    gsub(/[^[:alnum:]]+$/, "", word)
    if (length(word) > 0 && tolower(substr(word,1,1)) == tolower(substr(word,length(word),1)))
      print $i
  }
}' "$1"
