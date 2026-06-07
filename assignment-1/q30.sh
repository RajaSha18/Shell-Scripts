#!/bin/bash
# Menu program for choices 1 to 6.
read -rp "Enter your choice (1-6): " choice
case $choice in
  1) ls;;
  2) date;;
  3) ps;;
  4) who;;
  5) pwd;;
  6) exit 0;;
  *) echo "invalid option"; exit 1;;
esac
