#!/bin/bash
# Display users who are currently logged in and those who have logged out recently.
echo "Logged in users:"
who | awk '{ print $1 }' | sort -u

echo
if command -v last >/dev/null 2>&1; then
  echo "Recently logged out users:"
  last -w | awk '$0 !~ /still logged in/ { print $1 }' | grep -v '^$' | sort -u
else
  echo "Command 'last' not available on this system."
fi
