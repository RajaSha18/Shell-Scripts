#!/bin/bash
# Delete all .tmp files in / and its subdirectories not accessed or modified in the last 15 days.
find / -type f -name '*.tmp' -mtime +15 -atime +15 2>/dev/null -print -delete
