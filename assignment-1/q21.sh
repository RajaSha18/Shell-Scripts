#!/bin/bash
# Generate a report with commission based on salary thresholds.
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 employee_data_file"
  exit 1
fi
file="$1"
echo "This is the employee information"
echo "Todays date is : $(date '+%Y-%m-%d')"
echo "emp no. name salary age commission"
awk 'BEGIN { total=0; comm=0; count=0 }
{ salary=$3; if (salary < 500) c = salary * 0.05; else if (salary > 5000) c = salary * 0.10; else c = 0;
  printf "%s %s %s %s %.2f\n", $1, $2, $3, $4, c;
  total += salary; comm += c; count++ }
END { printf "The No. of employees is : %d\n", count; printf "The total salary is : Rs.%.2f\n", total; printf "The total commission is : Rs.%.2f\n", comm; print "Thanking you for seeing this report." }' "$file"
