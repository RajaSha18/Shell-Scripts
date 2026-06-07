#!/bin/bash
# Display orphan processes (processes whose parent PID is 1).
echo "Orphan processes (PPID = 1):"
ps -eo pid,ppid,comm --no-headers | awk '$2==1 { print }'
