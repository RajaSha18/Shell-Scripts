#!/bin/bash
# Merge two one-dimensional arrays using functions.
read_array() {
  local name="$1"
  local count
  read -rp "Enter number of elements for $name: " count
  if ! [[ "$count" =~ ^[0-9]+$ ]]; then
    echo "Invalid count."
    exit 1
  fi
  local i val
  for ((i=0; i<count; i++)); do
    read -rp "Enter element $((i+1)) for $name: " val
    eval "$name[$i]=\"$val\""
  done
  eval "${name}_count=$count"
}
merge_arrays() {
  local dest="$1" src1="$2" src2="$3"
  local count1 count2 i index
  eval "count1=\${${src1}_count}"
  eval "count2=\${${src2}_count}"
  for ((i=0; i<count1; i++)); do
    eval "$dest[$i]=\${${src1}[i]}"
  done
  for ((i=0; i<count2; i++)); do
    index=$((count1 + i))
    eval "$dest[$index]=\${${src2}[i]}"
  done
  eval "${dest}_count=$((count1 + count2))"
}
read_array arr1
read_array arr2
merge_arrays merged arr1 arr2
count=${merged_count}
echo "Merged array elements:"
for ((i=0; i<count; i++)); do
  eval "echo \${merged[i]}"
done
