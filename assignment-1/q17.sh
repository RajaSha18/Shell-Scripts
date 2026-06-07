#!/bin/bash
# Find word frequency in a file and print words with frequency 5 or more.
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 MATTER"
  exit 1
fi
awk '{
  for (i=1; i<=NF; i++) {
    word=tolower($i)
    gsub(/[^[:alnum:]]/, "", word)
    if (word != "") count[word]++
  }
}
END {
  for (w in count) if (count[w] >= 5) print w, count[w]
}' "$1"
