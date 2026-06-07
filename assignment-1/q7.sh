#!/bin/bash
# Count positive and negative numbers supplied on the command line.
pos=0
neg=0
for num in "$@"; do
  if [[ "$num" =~ ^-?[0-9]+$ ]]; then
    if [ "$num" -gt 0 ]; then
      pos=$((pos + 1))
    elif [ "$num" -lt 0 ]; then
      neg=$((neg + 1))
    fi
  else
    echo "Skipping non-integer value: $num"
  fi
done
printf "Positive numbers: %s\nNegative numbers: %s\n" "$pos" "$neg"
