#!/bin/bash
# Enter elements into an array and display the sum.
read -rp "Enter number of elements: " count
if ! [[ "$count" =~ ^[0-9]+$ ]] || [ "$count" -le 0 ]; then
  echo "Please enter a positive integer."
  exit 1
fi
sum=0
for ((i=1; i<=count; i++)); do
  read -rp "Enter element $i: " value
  if ! [[ "$value" =~ ^-?[0-9]+$ ]]; then
    echo "Please enter an integer."
    i=$((i - 1))
    continue
  fi
  sum=$((sum + value))
done
echo "Sum of elements: $sum"
