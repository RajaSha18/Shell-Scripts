#!/bin/bash
# Count the number of lines and words supplied on standard input.
lines=0
words=0
while IFS= read -r line; do
  lines=$((lines + 1))
  set -- $line
  words=$((words + $#))
done
printf "Lines: %s\nWords: %s\n" "$lines" "$words"
