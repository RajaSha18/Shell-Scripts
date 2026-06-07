#!/bin/bash
# Sort input from file IN and write sorted output to file OUT.
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 IN OUT"
  exit 1
fi
sort "$1" > "$2"
