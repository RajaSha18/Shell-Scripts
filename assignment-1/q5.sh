#!/bin/bash
# Display /etc/passwd information for a supplied username.
read -rp "Enter username: " username
if [ -z "$username" ]; then
  echo "No username supplied."
  exit 1
fi
if grep -qE "^${username}:" /etc/passwd; then
  grep -E "^${username}:" /etc/passwd
else
  echo "User '$username' not found in /etc/passwd."
fi
