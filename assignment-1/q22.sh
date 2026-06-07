#!/bin/bash
# Compute gross salary depending on the basic salary.
read -rp "Enter basic salary: " basic
if ! [[ "$basic" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
  echo "Invalid basic salary."
  exit 1
fi
if (( $(echo "$basic < 1500" | bc -l) )); then
  hra=$(echo "$basic * 0.10" | bc -l)
  da=$(echo "$basic * 0.90" | bc -l)
else
  hra=500
  da=$(echo "$basic * 0.98" | bc -l)
fi
gross=$(echo "$basic + $hra + $da" | bc -l)
printf "Basic: %s\nHRA: %s\nDA: %s\nGross Salary: %s\n" "$basic" "$hra" "$da" "$gross"
