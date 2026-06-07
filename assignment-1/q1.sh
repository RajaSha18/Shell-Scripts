#!/bin/bash
# Greet the user based on the current system time.
current_hour=$(date +%H)
if [ "$current_hour" -lt 12 ]; then
  echo "GOOD MORNING"
elif [ "$current_hour" -lt 17 ]; then
  echo "GOOD AFTERNOON"
elif [ "$current_hour" -lt 21 ]; then
  echo "GOOD EVENING"
else
  echo "GOOD NIGHT"
fi
