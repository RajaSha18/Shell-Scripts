#!/bin/bash
# Calculate factorial of a number passed as a command line argument.
factorial() {
  local n=$1
  local result=1
  for ((i=2; i<=n; i++)); do
    result=$((result * i))
  done
  echo "$result"
}
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 number"
  exit 1
fi
if ! [[ "$1" =~ ^[0-9]+$ ]]; then
  echo "Please provide a non-negative integer."
  exit 1
fi
result=$(factorial "$1")
echo "Factorial of $1 is $result"
