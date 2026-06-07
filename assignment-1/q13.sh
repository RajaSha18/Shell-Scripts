#!/bin/bash
# Compile and execute all C files in the current directory.
for src in *.c; do
  [ -e "$src" ] || continue
  exe="${src%.c}.out"
  echo "Compiling $src -> $exe"
  if gcc "$src" -o "$exe"; then
    echo "Executing $exe"
    ./$exe
  else
    echo "Compilation failed for $src"
  fi
done
