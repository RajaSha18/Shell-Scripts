#!/bin/bash
# Menu-driven employee record manager stored in employees.txt.
data_file=employees.txt
if [ ! -f "$data_file" ]; then
  touch "$data_file"
fi
while true; do
  echo "1) Find employee by emp_no"
  echo "2) Display emp_no and emp_sal for all employees"
  echo "3) Append new record"
  echo "4) Exit"
  read -rp "Choose an option: " opt
  case $opt in
    1)
      read -rp "Enter emp_no: " emp_no
      grep -E "^$emp_no:" "$data_file" || echo "Record not found."
      ;;
    2)
      awk -F: '{ print $1, $3 }' "$data_file"
      ;;
    3)
      read -rp "Enter emp_no: " emp_no
      read -rp "Enter emp_name: " emp_name
      read -rp "Enter emp_sal: " emp_sal
      echo "$emp_no:$emp_name:$emp_sal" >> "$data_file"
      echo "Record appended."
      ;;
    4) exit 0;;
    *) echo "Invalid option.";;
  esac
done
