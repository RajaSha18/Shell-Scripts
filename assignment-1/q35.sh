#!/bin/bash
# Count blanks present in a sentence.
read -rp "Enter a sentence: " sentence
count=$(echo -n "$sentence" | tr -cd ' ' | wc -c)
echo "Number of blanks: $count"
