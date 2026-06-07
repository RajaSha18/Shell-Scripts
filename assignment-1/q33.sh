#!/bin/bash
# Sort two files and merge them into a third file provided by the user.
if [ "$#" -ne 3 ]; then
  echo "Usage: $0 file1 file2 output_file"
  exit 1
fi
sort "$1" > "/tmp/sorted1.$$"
sort "$2" > "/tmp/sorted2.$$"
cat "/tmp/sorted1.$$" "/tmp/sorted2.$$" > "$3"
rm -f "/tmp/sorted1.$$" "/tmp/sorted2.$$"
echo "Merged sorted contents into $3"
