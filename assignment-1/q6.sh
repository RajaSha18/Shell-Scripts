#!/bin/bash
# Store name, size, and permissions of regular files in the current directory into a file named backup.
backup_file="backup"
: > "$backup_file"
for f in *; do
  if [ -f "$f" ]; then
    perms=$(stat -c '%A' "$f")
    size=$(stat -c '%s' "$f")
    echo "$f $size $perms" >> "$backup_file"
  fi
done
echo "Backup information written to $backup_file"
