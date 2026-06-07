#!/bin/bash
# Create a file with the list of currently logged in users.
output=logged_in_users.txt
who | awk '{ print $1 }' | sort -u > "$output"
echo "Logged in user list written to $output"
