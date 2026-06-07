#!/bin/bash
# Copy the content of one file to another.
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 source_file destination_file"
  exit 1
fi
cp -- "$1" "$2"
