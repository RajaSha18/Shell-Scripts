#!/bin/bash
# Display the program name and each command line argument on a separate line.
echo "Program name: $0"
index=1
for arg in "$@"; do
  echo "Argument $index: $arg"
  index=$((index + 1))
done
