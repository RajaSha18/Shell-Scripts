#!/bin/bash
# Display the PID of the init process.
echo "Init PID: $(ps -p 1 -o pid= | tr -d ' ')"
