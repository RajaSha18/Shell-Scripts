#!/bin/bash
# Check whether a username is valid by looking in /etc/passwd.
read -rp "Enter username: " username
if [ -z "$username" ]; then
  echo "No username supplied."
  exit 1
fi
if grep -qE "^${username}:" /etc/passwd; then
  echo "User '$username' is valid."
else
  echo "User '$username' is not valid."
fi
